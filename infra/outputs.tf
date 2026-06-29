output "network_name" {
  description = "Nombre de la red virtual creada por Terraform."
  value       = libvirt_network.pentest_net.name
}

output "network_cidr" {
  description = "Rango CIDR de la red virtual."
  value       = var.network_cidr
}

output "pool_path" {
  description = "Ruta del pool de almacenamiento."
  value       = libvirt_pool.pentest_pool.path
}

output "domains" {
  description = "Nombres de las máquinas virtuales desplegadas."
  value = {
    baja  = libvirt_domain.kioptrix1.name
    media = libvirt_domain.vulnos2.name
    alta  = libvirt_domain.stapler.name
  }
}
