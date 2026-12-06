output "teamcity_server_url" {
  description = "URL TeamCity Server"
  value       = "http://${yandex_compute_instance.teamcity_server.network_interface[0].nat_ip_address}:8111"
}

output "teamcity_server_ip" {
  description = "IP TeamCity Server"
  value       = yandex_compute_instance.teamcity_server.network_interface[0].nat_ip_address
}

output "teamcity_agent_ip" {
  description = "IP TeamCity Agent"
  value       = yandex_compute_instance.teamcity_agent.network_interface[0].nat_ip_address
}

output "nexus_ip" {
  description = "IP Nexus"
  value       = yandex_compute_instance.nexus.network_interface[0].nat_ip_address
}
