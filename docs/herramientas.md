# Guía de instalación de herramientas · CachyOS / Arch Linux

## 1. Habilitar KVM

```bash
# Verificar que el módulo kvm está cargado
lsmod | grep kvm

# Verificar /dev/kvm
ls -l /dev/kvm

# Si no existe, activar e iniciar libvirtd
sudo systemctl enable --now libvirtd
sudo usermod -aG libvirt,kvm $USER
# Cerrar sesión y volver a iniciar para aplicar grupos
```

## 2. Instalar Terraform

```bash
sudo pacman -S terraform
terraform -version
```

## 3. Instalar QEMU / libvirt / dnsmasq

```bash
sudo pacman -S qemu-full libvirt dnsmasq iptables-nft edk2-ovmf
sudo systemctl enable --now libvirtd
```

## 4. Instalar herramientas de pentesting

```bash
# Escaneo y descubrimiento
sudo pacman -S nmap arp-scan netdiscover

# Enumeración web
sudo pacman -S gobuster dirbuster wordlists
# o instalar desde AUR: feroxbuster, dirsearch

# Frameworks y utilidades
sudo pacman -S metasploit
yay -S burpsuite-professional   # o burpsuite-community-edition

# Escalada de privilegios
sudo pacman -S unix-privesc-check
# Descargar linpeas manualmente:
curl -L https://github.com/carlospolop/PEASS-ng/releases/latest/download/linpeas.sh -o ~/tools/linpeas.sh
chmod +x ~/tools/linpeas.sh
```

## 5. Configurar proveedor libvirt para Terraform

```bash
cd infra/
terraform init
```

Terraform descargará automáticamente el proveedor `dmacvicar/libvirt`.

## 6. Verificación previa

```bash
virsh list --all
virsh net-list --all
virsh pool-list --all
```
