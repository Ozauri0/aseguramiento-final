#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# iniciar-lab.sh
# Verifica el entorno, inicializa Terraform y aplica la infraestructura.
# ---------------------------------------------------------------------------
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INFRA_DIR="$(dirname "$SCRIPT_DIR")/infra"

echo "[INFO] Verificando servicios de libvirt..."
if ! systemctl is-active --quiet libvirtd 2>/dev/null && ! systemctl is-active --quiet libvirtd.service 2>/dev/null; then
  echo "[WARN] libvirtd no parece estar activo. Intentando iniciar..."
  sudo systemctl start libvirtd || true
fi

echo "[INFO] Verificando KVM..."
if [ ! -e /dev/kvm ]; then
  echo "[ERROR] /dev/kvm no existe. Asegúrate de que la virtualización está habilitada en BIOS/UEFI."
  exit 1
fi

echo "[INFO] Cambiando a $INFRA_DIR"
cd "$INFRA_DIR"

echo "[INFO] Inicializando Terraform..."
terraform init -upgrade

echo "[INFO] Validando configuración..."
terraform validate

echo "[INFO] Plan de cambios..."
terraform plan -out=tfplan

echo "[INFO] Aplicando infraestructura..."
terraform apply tfplan

echo "[OK] Infraestructura desplegada."
echo "[INFO] Dominios activos:"
virsh list --all | grep -E 'kioptrix1|vulnos2|stapler' || true

echo "[INFO] Espera ~60-90 segundos a que las máquinas obtengan IP por DHCP."
echo "[INFO] Luego ejecuta: sudo arp-scan -l -I \$(terraform output -raw network_name)"
