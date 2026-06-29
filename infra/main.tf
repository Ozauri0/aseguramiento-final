# ---------------------------------------------------------------------------
# Laboratorio de Pentesting Progresivo con Terraform + KVM
# ---------------------------------------------------------------------------
# Este archivo define:
#   - Un pool de almacenamiento local para los discos QCOW2.
#   - Una red NAT aislada con DHCP activado (192.168.123.0/24).
#   - Tres máquinas vulnerables de VulnHub conectadas a dicha red.
# ---------------------------------------------------------------------------

# ---------------------------------------------------------------------------
# Pool de almacenamiento
# ---------------------------------------------------------------------------
resource "libvirt_pool" "pentest_pool" {
  name = var.pool_name
  type = "dir"
  path = var.pool_path
}

# ---------------------------------------------------------------------------
# Red NAT aislada con DHCP
# ---------------------------------------------------------------------------
resource "libvirt_network" "pentest_net" {
  name      = var.network_name
  mode      = "nat"
  domain    = var.network_domain
  addresses = [var.network_cidr]

  dhcp {
    enabled = true
  }

  dns {
    enabled = true
  }
}

# ---------------------------------------------------------------------------
# Discos QCOW2 de las máquinas vulnerables
# Los volúmenes se crean a partir de los archivos convertidos previamente
# con qemu-img (scripts/convertir-discos.sh).
# ---------------------------------------------------------------------------
resource "libvirt_volume" "kioptrix1" {
  name             = "kioptrix1.qcow2"
  pool             = libvirt_pool.pentest_pool.name
  base_volume_name = var.disk_kioptrix1
  format           = "qcow2"
}

resource "libvirt_volume" "vulnos2" {
  name             = "vulnos2.qcow2"
  pool             = libvirt_pool.pentest_pool.name
  base_volume_name = var.disk_vulnos2
  format           = "qcow2"
}

resource "libvirt_volume" "stapler" {
  name             = "stapler.qcow2"
  pool             = libvirt_pool.pentest_pool.name
  base_volume_name = var.disk_stapler
  format           = "qcow2"
}

# ---------------------------------------------------------------------------
# Máquina vulnerable · Dificultad Baja
# ---------------------------------------------------------------------------
resource "libvirt_domain" "kioptrix1" {
  name       = "kioptrix1"
  memory     = var.memory_low
  vcpu       = var.vcpu_low
  machine    = "q35"
  qemu_agent = true

  network_interface {
    network_name = libvirt_network.pentest_net.name
  }

  disk {
    volume_id = libvirt_volume.kioptrix1.id
  }

  console {
    type        = "pty"
    target_port = "0"
    target_type = "serial"
  }

  graphics {
    type        = "spice"
    listen_type = "none"
  }
}

# ---------------------------------------------------------------------------
# Máquina vulnerable · Dificultad Media
# ---------------------------------------------------------------------------
resource "libvirt_domain" "vulnos2" {
  name       = "vulnos2"
  memory     = var.memory_medium
  vcpu       = var.vcpu_medium
  machine    = "q35"
  qemu_agent = true

  network_interface {
    network_name = libvirt_network.pentest_net.name
  }

  disk {
    volume_id = libvirt_volume.vulnos2.id
  }

  console {
    type        = "pty"
    target_port = "0"
    target_type = "serial"
  }

  graphics {
    type        = "spice"
    listen_type = "none"
  }
}

# ---------------------------------------------------------------------------
# Máquina vulnerable · Dificultad Alta
# ---------------------------------------------------------------------------
resource "libvirt_domain" "stapler" {
  name       = "stapler"
  memory     = var.memory_high
  vcpu       = var.vcpu_high
  machine    = "q35"
  qemu_agent = true

  network_interface {
    network_name = libvirt_network.pentest_net.name
  }

  disk {
    volume_id = libvirt_volume.stapler.id
  }

  console {
    type        = "pty"
    target_port = "0"
    target_type = "serial"
  }

  graphics {
    type        = "spice"
    listen_type = "none"
  }
}
