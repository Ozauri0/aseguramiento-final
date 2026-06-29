# Contexto del agente · aseguramiento-final

## Propósito

Proyecto académico de pentesting progresivo. El objetivo es desplegar tres máquinas vulnerables de VulnHub con Terraform sobre KVM y documentar la explotación.

## Convenciones

- El código Terraform usa el proveedor `dmacvicar/libvirt` y está pensado para ejecutarse en Linux (CachyOS/Arch) con KVM.
- Los scripts de shell deben ser compatibles con `bash` y ejecutarse en el anfitrión Linux.
- La documentación principal vive en `docs/bitacora.md`.
- Las capturas de pantalla se guardan en `capturas/` con nombres descriptivos: `<maquina>_<fase>_<numero>.png`.

## Máquinas seleccionadas

| Dificultad | Máquina         | Serie    | Vector principal esperado                              |
|------------|-----------------|----------|--------------------------------------------------------|
| Baja       | Kioptrix Level 1| Kioptrix | Samba / mod_ssl / trans2open                           |
| Media      | VulnOS 2        | VulnOS   | SQLi → file upload → kernel privilege escalation       |
| Alta       | Stapler         | -        | Múltiples servicios, WordPress, SMB, restricted shell  |

## Scripts disponibles

- `scripts/convertir-discos.sh`: convierte discos `.vmdk`/`.ova` a `.qcow2`.
- `scripts/iniciar-lab.sh`: inicializa y aplica Terraform.
- `scripts/destruir-lab.sh`: destruye la infraestructura con `terraform destroy`.
- `scripts/recolectar-evidencia.sh`: recopila información post-explotación dentro de la máquina objetivo.

## Pendientes / notas del entorno

- **Validación en CachyOS**: actualmente Terraform **no está instalado** en la máquina CachyOS del usuario. El despliegue real y la validación final contra libvirt deben ejecutarse allí una vez instalado el paquete `terraform` (`sudo pacman -S terraform`).
- **Validación en Windows**: ✅ completada. Se descargó Terraform 1.15.7 portable en `.tools/terraform/`. Resultados:
  - `terraform fmt infra/` → sin cambios (formato correcto).
  - `terraform validate` → `Success! The configuration is valid.`
  - Se generó `infra/.terraform.lock.hcl` con la versión del provider `dmacvicar/libvirt v0.7.6`. Se recomienda versionar este archivo.

## Antes de modificar

- Si cambias `infra/main.tf`, valida con `terraform fmt` y `terraform validate`.
- Si cambias máquinas, actualiza `docs/maquinas.md` y `docs/bitacora.md`.
- No subir archivos de disco `.vmdk`, `.qcow2`, `.iso` ni estados de Terraform al repositorio.
