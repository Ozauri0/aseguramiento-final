#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# recolectar-evidencia.sh
# Recopila información de post-explotación útil para la bitácora.
# Ejecutar desde una shell inicial obtenida en la máquina objetivo.
# ---------------------------------------------------------------------------
set -uo pipefail

SALIDA="evidencia_$(hostname)_$(date +%Y%m%d_%H%M%S).txt"
{
  echo "===== Hostname ====="
  hostname

  echo ""
  echo "===== Usuario actual ====="
  id
  whoami

  echo ""
  echo "===== Kernel y SO ====="
  uname -a
  cat /etc/os-release 2>/dev/null || true

  echo ""
  echo "===== Usuarios del sistema ====="
  cat /etc/passwd

  echo ""
  echo "===== Grupos privilegiados ====="
  getent group root sudo wheel admin 2>/dev/null || true

  echo ""
  echo "===== Puertos abiertos (locales) ====="
  (ss -tulnp 2>/dev/null || netstat -tulnp 2>/dev/null || true)

  echo ""
  echo "===== Procesos interesantes ====="
  ps aux --sort=-%mem 2>/dev/null | head -n 20 || ps aux | head -n 20

  echo ""
  echo "===== SUID binaries ====="
  find / -perm -4000 -type f 2>/dev/null

  echo ""
  echo "===== Capabilities ====="
  getcap -r / 2>/dev/null || true

  echo ""
  echo "===== Tareas cron ====="
  cat /etc/crontab 2>/dev/null || true
  ls -la /etc/cron.* 2>/dev/null || true
  crontab -l 2>/dev/null || true

  echo ""
  echo "===== Sudoers (requiere permisos) ====="
  sudo -l 2>/dev/null || true

  echo ""
  echo "===== Variables de entorno ====="
  env

  echo ""
  echo "===== Interfaces y rutas ====="
  ip addr 2>/dev/null || ifconfig 2>/dev/null || true
  ip route 2>/dev/null || route 2>/dev/null || true

} | tee "$SALIDA"

echo ""
echo "[OK] Evidencia guardada en: $SALIDA"
