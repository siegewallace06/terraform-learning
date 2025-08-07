
# Provider configuration
provider "docker" {}

# Docker network for container isolation
resource "docker_network" "nginx_net" {
  name = var.network_name
}

# Pull the official PostgreSQL image
resource "docker_image" "postgres" {
  name         = var.postgres_image
  keep_locally = true
}

# Pull the official Redis image
resource "docker_image" "redis" {
  name         = var.redis_image
  keep_locally = true
}

# Pull the official Adminer image
resource "docker_image" "adminer" {
  name         = var.adminer_image
  keep_locally = true
}

# Pull the official nginx image
resource "docker_image" "nginx" {
  name         = var.nginx_image
  keep_locally = true
}

# Optional: Docker volume for persistent storage (uncomment if needed)
# resource "docker_volume" "nginx_data" {
#   name = "nginx_data"
# }

# Optional: Docker volume for PostgreSQL data
resource "docker_volume" "postgres_data" {
  name = "postgres_data"
}

# Optional: Docker volume for Redis data
resource "docker_volume" "redis_data" {
  name = "redis_data"
}

# Run the nginx container
resource "docker_container" "nginx" {
  name  = var.container_name
  image = docker_image.nginx.image_id
  networks_advanced {
    name = docker_network.nginx_net.name
  }
  ports {
    internal = var.internal_port
    external = var.external_port
  }
  # Uncomment to mount persistent storage
  # mounts {
  #   target = "/usr/share/nginx/html"
  #   source = docker_volume.nginx_data.name
  #   type   = "volume"
  # }
  restart = "unless-stopped"
  env     = var.nginx_env
  # Add healthcheck if needed
  # healthcheck {
  #   test     = ["CMD", "curl", "-f", "http://localhost"]
  #   interval = "30s"
  #   timeout  = "10s"
  #   retries  = 3
  # }
  depends_on = [docker_network.nginx_net]
}

# Run the PostgreSQL container
resource "docker_container" "postgres" {
  name  = var.postgres_container_name
  image = docker_image.postgres.image_id
  networks_advanced {
    name = docker_network.nginx_net.name
  }
  ports {
    internal = 5432
    external = var.postgres_external_port
  }
  env = [
    "POSTGRES_USER=${var.postgres_user}",
    "POSTGRES_PASSWORD=${var.postgres_password}",
    "POSTGRES_DB=${var.postgres_db}"
  ]
  mounts {
    target = "/var/lib/postgresql/data"
    source = docker_volume.postgres_data.name
    type   = "volume"
  }
  restart    = "unless-stopped"
  depends_on = [docker_network.nginx_net]
}

# Run the Redis container
resource "docker_container" "redis" {
  name  = var.redis_container_name
  image = docker_image.redis.image_id
  networks_advanced {
    name = docker_network.nginx_net.name
  }
  ports {
    internal = 6379
    external = var.redis_external_port
  }
  mounts {
    target = "/data"
    source = docker_volume.redis_data.name
    type   = "volume"
  }
  restart    = "unless-stopped"
  depends_on = [docker_network.nginx_net]
}

# Run the Adminer container (DB web UI)
resource "docker_container" "adminer" {
  name  = var.adminer_container_name
  image = docker_image.adminer.image_id
  networks_advanced {
    name = docker_network.nginx_net.name
  }
  ports {
    internal = 8080
    external = var.adminer_external_port
  }
  restart    = "unless-stopped"
  depends_on = [docker_network.nginx_net, docker_container.postgres]
}
