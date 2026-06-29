#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# convertir-discos.sh
# Convierte los discos .vmdk descargados de VulnHub a .qcow2 para KVM.
# Soporta archivos .vmdk sueltos y archivos .ova (tar con vmdk dentro).
# ---------------------------------------------------------------------------
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
INFRA_DIR="$PROJECT_DIR/infra"

# Cargar configuración de Terraform si existe
if [ -f "$INFRA_DIR/terraform.tfvars" ]; then
  POOL_PATH=$(grep '^pool_path' "$INFRA_DIR/terraform.tfvars" | cut -d'=' -f2 | tr -d ' "')
else
  POOL_PATH="/var/lib/libvirt/images/pentest-lab"
fi

POOL_PATH="${POOL_PATH:-/var/lib/libvirt/images/pentest-lab}"
DOWNLOADS_DIR="${1:-$PROJECT_DIR/descargas}"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

mkdir -p "$POOL_PATH"

echo "[INFO] Directorio de descargas: $DOWNLOADS_DIR"
echo "[INFO] Pool de destino: $POOL_PATH"

# Mapeo: nombre base esperado -> posibles nombres de origen VMDK/OVA
declare -A TARGETS=(
  ["Kioptrix_Level_1.qcow2"]="Kioptrix - Level 1.vmdk|Kioptrix_Level_1.vmdk|Kioptrix.ova|Kioptrix-Level1.vmdk|Kioptrix-Level1.ova"
  ["VulnOS_2.qcow2"]="VulnOSv2.vmdk|VulnOS_2.vmdk|VulnOS2.vmdk|VulnOS_2.ova|VulnOS2.ova"
  ["Stapler.qcow2"]="Stapler.vmdk|Stapler.ova"
)

encontrar_origen() {
  local posibles="$1"
  IFS='|' read -ra CANDIDATOS <<< "$posibles"
  for candidato in "${CANDIDATOS[@]}"; do
    if [ -f "$DOWNLOADS_DIR/$candidato" ]; then
      echo "$DOWNLOADS_DIR/$candidato"
      return 0
    fi
  done
  return 1
}

convertir() {
  local destino="$1"
  local posibles="$2"
  local origen=""

  if ! origen=$(encontrar_origen "$posibles"); then
    echo "[ADVERTENCIA] No se encontró disco origen para $destino"
    return 0
  fi

  if [ -f "$POOL_PATH/$destino" ]; then
    echo "[INFO] $destino ya existe, omitiendo."
    return 0
  fi

  local vmdk="$origen"

  # Si es un .ova, extraer el VMDK interno
  if [[ "$origen" == *.ova ]]; then
    echo "[INFO] Extrayendo VMDK de $origen"
    tar -xf "$origen" -C "$TMP_DIR"
    vmdk=$(find "$TMP_DIR" -maxdepth 2 -type f \( -name '*.vmdk' -o -name '*.vdi' \) | head -n 1)
    if [ -z "$vmdk" ]; then
      echo "[ERROR] No se encontró disco dentro de $origen"
      return 1
    fi
    echo "[INFO] Disco extraído: $vmdk"
  fi

  echo "[INFO] Convirtiendo: $vmdk -> $POOL_PATH/$destino"
  qemu-img convert -f vmdk -O qcow2 "$vmdk" "$POOL_PATH/$destino"
  echo "[OK] $destino convertido."
}

for destino in "${!TARGETS[@]}"; do
  convertir "$destino" "${TARGETS[$destino]}"
done

# Refrescar el pool de libvirt para que Terraform vea los volúmenes base
POOL_NAME="${POOL_NAME:-pentest_pool}"
if virsh pool-info "$POOL_NAME" &>/dev/null; then
  echo "[INFO] Refrescando pool $POOL_NAME"
  virsh pool-refresh "$POOL_NAME" || true
else
  echo "[INFO] El pool $POOL_NAME aún no existe; Terraform lo creará."
fi

echo "[INFO] Archivos en el pool:"
ls -lh "$POOL_PATH"
