variable "libvirt_uri" {
  description = "URI de conexión a libvirt. Por defecto sesión local del sistema."
  type        = string
  default     = "qemu:///system"
}

variable "pool_name" {
  description = "Nombre del pool de almacenamiento de libvirt."
  type        = string
  default     = "pentest_pool"
}

variable "pool_path" {
  description = "Ruta del directorio donde se almacenarán los discos QCOW2."
  type        = string
  default     = "/var/lib/libvirt/images/pentest-lab"
}

variable "network_name" {
  description = "Nombre de la red virtual aislada."
  type        = string
  default     = "pentest-net"
}

variable "network_domain" {
  description = "Dominio interno de la red virtual."
  type        = string
  default     = "pentest.local"
}

variable "network_cidr" {
  description = "Rango de red CIDR para la red NAT con DHCP."
  type        = string
  default     = "192.168.123.0/24"
}

variable "disk_kioptrix1" {
  description = "Nombre del archivo QCOW2 base para Kioptrix Level 1."
  type        = string
  default     = "Kioptrix_Level_1.qcow2"
}

variable "disk_vulnos2" {
  description = "Nombre del archivo QCOW2 base para VulnOS 2."
  type        = string
  default     = "VulnOS_2.qcow2"
}

variable "disk_stapler" {
  description = "Nombre del archivo QCOW2 base para Stapler."
  type        = string
  default     = "Stapler.qcow2"
}

variable "memory_low" {
  description = "RAM en MB para la máquina de dificultad baja."
  type        = number
  default     = 512
}

variable "vcpu_low" {
  description = "Número de vCPUs para la máquina de dificultad baja."
  type        = number
  default     = 1
}

variable "memory_medium" {
  description = "RAM en MB para la máquina de dificultad media."
  type        = number
  default     = 1024
}

variable "vcpu_medium" {
  description = "Número de vCPUs para la máquina de dificultad media."
  type        = number
  default     = 1
}

variable "memory_high" {
  description = "RAM en MB para la máquina de dificultad alta."
  type        = number
  default     = 1536
}

variable "vcpu_high" {
  description = "Número de vCPUs para la máquina de dificultad alta."
  type        = number
  default     = 2
}
