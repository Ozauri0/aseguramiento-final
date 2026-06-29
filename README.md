# Aseguramiento Final · Laboratorio de Pentesting Progresivo

> Infraestructura como Código (Terraform + KVM) para desplegar tres máquinas vulnerables de dificultad creciente (Baja, Media, Alta) y practicar metodología profesional de pentesting.

## Estructura del proyecto

```text
aseguramiento-final/
├── README.md                  # Este archivo
├── AGENTS.md                  # Contexto para agentes de código
├── .gitignore                 # Archivos a ignorar en git
├── infra/                     # Código Terraform
│   ├── provider.tf
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
├── scripts/                   # Scripts auxiliares
│   ├── convertir-discos.sh    # VMDK → QCOW2
│   ├── iniciar-lab.sh         # Levantar entorno
│   ├── destruir-lab.sh        # Destruir entorno
│   └── recolectar-evidencia.sh# Recolección post-explotación
├── docs/                      # Documentación del entregable
│   ├── bitacora.md            # Bitácora técnica completa
│   ├── maquinas.md            # Fichas de las máquinas VulnHub
│   └── herramientas.md        # Guía de instalación en Arch/CachyOS
└── capturas/                  # Screenshots de cada fase (vacía inicialmente)
```

## Requisitos mínimos

- **Sistema anfitrión**: Linux con KVM/QEMU habilitado (testeado en CachyOS/Arch).
- **CPU**: virtualización VT-x/AMD-V activada.
- **RAM**: 8 GB mínimo recomendado.
- **Disco**: ~15 GB libres para las tres máquinas.
- **Software**: `terraform`, `qemu`, `libvirt`, `dnsmasq`, `arp-scan`, `nmap`, `gobuster`, `burpsuite`/`community`, `metasploit`, `linpeas`.

> **Nota sobre Windows**: este repositorio se puede editar y versionar en Windows. Para facilitar la validación sin instalar nada en el sistema, se incluye una copia portable de Terraform en `.tools/terraform/` (ver `AGENTS.md`). El despliegue real con KVM/libvirt debe ejecutarse en la máquina Linux.

## Inicio rápido

1. **Clonar/posicionar** el proyecto en la máquina Linux:

   ```bash
   cd ~/proyectos/aseguramiento-final
   ```

2. **Instalar dependencias** (ver [`docs/herramientas.md`](docs/herramientas.md)).

3. **Descargar las máquinas** de VulnHub indicadas en [`docs/maquinas.md`](docs/maquinas.md).

4. **Hacer ejecutables los scripts** (solo la primera vez):

   ```bash
   chmod +x scripts/*.sh
   ```

5. **Convertir los discos** VMDK a QCOW2:

   ```bash
   ./scripts/convertir-discos.sh
   ```

   > ⚠️ Es importante convertir los discos **antes** de ejecutar `terraform apply`, ya que `main.tf` referencia los volúmenes `.qcow2` ya existentes en el pool de libvirt.

6. **Inicializar y aplicar Terraform**:

   ```bash
   ./scripts/iniciar-lab.sh
   ```

6. **Descubrir IPs** y comenzar el pentesting siguiendo [`docs/bitacora.md`](docs/bitacora.md).

## Principales comandos

```bash
# Descubrimiento de máquinas en la red virtual
sudo arp-scan -l -I virbr1

# Escaneo completo
sudo nmap -sC -sV -p- <IP>

# Enumeración web
gobuster dir -u http://<IP> -w /usr/share/wordlists/dirbuster/directory-list-2.3-medium.txt

# Consola de una VM si no levanta red
virsh console kioptrix1
```

## Entregables

- [`infra/main.tf`](infra/main.tf): infraestructura completa.
- [`docs/bitacora.md`](docs/bitacora.md): bitácora técnica con PoCs, troubleshooting y reflexiones.
- [`scripts/`](scripts/): automatización de conversión de discos y recolección de evidencias.

## Advertencia ética y legal

Este laboratorio debe ejecutarse **únicamente en un entorno aislado** (red NAT privada, sin salida a redes corporativas). Nunca escanees ni ataques sistemas que no tengas autorización explícita por escrito.
