#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# destruir-lab.sh
# Destruye la infraestructura desplegada con Terraform de forma controlada.
# ---------------------------------------------------------------------------
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INFRA_DIR="$(dirname "$SCRIPT_DIR")/infra"

cd "$INFRA_DIR"

echo "[ADVERTENCIA] Esta acción destruirá las máquinas virtuales y la red virtual."
echo "[INFO] Directorio de trabajo: $INFRA_DIR"

terraform destroy

echo "[OK] Infraestructura destruida."
echo "[INFO] Los discos .qcow2 en el pool se conservan a menos que se eliminen manualmente."
