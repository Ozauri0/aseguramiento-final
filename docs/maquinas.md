# Fichas de máquinas vulnerables

| Dificultad | Máquina               | Serie       | Enlace VulnHub                                                                 | Notas                                                                 |
|------------|-----------------------|-------------|----------------------------------------------------------------------------------|-----------------------------------------------------------------------|
| Baja       | Kioptrix Level 1      | Kioptrix    | https://www.vulnhub.com/entry/kioptrix-level-1-1,22/                             | Samba trans2open, Apache mod_ssl, CGI. Ideal para primer shell.       |
| Media      | VulnOS 2              | VulnOS      | https://www.vulnhub.com/entry/vulnos-2,147/                                      | SQLi, file upload, kernel local privilege escalation.                 |
| Alta       | Stapler               | -           | https://www.vulnhub.com/entry/stapler-1,150/                                     | Varios servicios (FTP anon, SMB, WordPress, restricted shell).        |

## Instrucciones de descarga

1. Visita cada enlace y descarga el archivo `.ova` o `.zip`.
2. Extrae el contenido; normalmente obtendrás uno o varios archivos `.vmdk`.
3. Copia/mueve los archivos a `aseguramiento-final/descargas/`.

## Conversión a QCOW2

Ejecuta desde la raíz del proyecto en Linux:

```bash
./scripts/convertir-discos.sh
```

El script buscará los archivos `.vmdk` en `descargas/` y generará los `.qcow2` en el pool de libvirt (`/var/lib/libvirt/images/pentest-lab` por defecto).

## Nombres esperados tras la conversión

| Máquina            | Archivo QCOW2 esperado        |
|--------------------|-------------------------------|
| Kioptrix Level 1   | `Kioptrix_Level_1.qcow2`      |
| VulnOS 2           | `VulnOS_2.qcow2`              |
| Stapler            | `Stapler.qcow2`               |

Si los nombres originales difieren, renombra los archivos resultantes o ajusta las variables `disk_*` en `infra/terraform.tfvars`.
