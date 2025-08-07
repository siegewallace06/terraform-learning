# Output values for review and debugging

output "nginx_container_id" {
  description = "The ID of the nginx container."
  value       = docker_container.nginx.id
}

output "nginx_container_name" {
  description = "The name of the nginx container."
  value       = docker_container.nginx.name
}

output "nginx_container_ip" {
  description = "The IP address of the nginx container."
  value       = docker_container.nginx.network_data[0].ip_address
}

output "nginx_image_id" {
  description = "The ID of the nginx image."
  value       = docker_image.nginx.image_id
}

output "nginx_network_name" {
  description = "The name of the Docker network used."
  value       = docker_network.nginx_net.name
}

# PostgreSQL outputs
output "postgres_container_id" {
  description = "The ID of the PostgreSQL container."
  value       = docker_container.postgres.id
}

output "postgres_container_ip" {
  description = "The IP address of the PostgreSQL container."
  value       = docker_container.postgres.network_data[0].ip_address
}

# Redis outputs
output "redis_container_id" {
  description = "The ID of the Redis container."
  value       = docker_container.redis.id
}

output "redis_container_ip" {
  description = "The IP address of the Redis container."
  value       = docker_container.redis.network_data[0].ip_address
}

# Adminer outputs
output "adminer_container_id" {
  description = "The ID of the Adminer container."
  value       = docker_container.adminer.id
}

output "adminer_url" {
  description = "URL to access Adminer web interface."
  value       = "http://localhost:${var.adminer_external_port}"
}

# Service URLs
output "nginx_url" {
  description = "URL to access Nginx web server."
  value       = "http://localhost:${var.external_port}"
}

output "postgres_connection_string" {
  description = "PostgreSQL connection string for local access."
  value       = "postgresql://${var.postgres_user}:${var.postgres_password}@localhost:${var.postgres_external_port}/${var.postgres_db}"
  sensitive   = true
}
