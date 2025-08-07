# Input variables for production-ready local Docker Nginx

variable "nginx_image" {
  description = "Docker image to use for nginx"
  type        = string
  default     = "nginx:latest"
}

variable "container_name" {
  description = "Name of the nginx container"
  type        = string
  default     = "nginx_container"
}

variable "network_name" {
  description = "Docker network name"
  type        = string
  default     = "nginx_network"
}

variable "internal_port" {
  description = "Internal port nginx listens on"
  type        = number
  default     = 80
}

variable "external_port" {
  description = "External port to map to nginx"
  type        = number
  default     = 8080
}

variable "nginx_env" {
  description = "Environment variables for nginx container"
  type        = list(string)
  default     = []
}

# PostgreSQL variables
variable "postgres_image" {
  description = "Docker image to use for PostgreSQL"
  type        = string
  default     = "postgres:16-alpine"
}

variable "postgres_container_name" {
  description = "Name of the PostgreSQL container"
  type        = string
  default     = "postgres_container"
}

variable "postgres_external_port" {
  description = "External port to map to PostgreSQL"
  type        = number
  default     = 5432
}

variable "postgres_user" {
  description = "PostgreSQL username"
  type        = string
  default     = "postgres"
}

variable "postgres_password" {
  description = "PostgreSQL password"
  type        = string
  default     = "postgres"
  sensitive   = true
}

variable "postgres_db" {
  description = "PostgreSQL database name"
  type        = string
  default     = "appdb"
}

# Redis variables
variable "redis_image" {
  description = "Docker image to use for Redis"
  type        = string
  default     = "redis:7-alpine"
}

variable "redis_container_name" {
  description = "Name of the Redis container"
  type        = string
  default     = "redis_container"
}

variable "redis_external_port" {
  description = "External port to map to Redis"
  type        = number
  default     = 6380
}

# Adminer variables
variable "adminer_image" {
  description = "Docker image to use for Adminer"
  type        = string
  default     = "adminer:latest"
}

variable "adminer_container_name" {
  description = "Name of the Adminer container"
  type        = string
  default     = "adminer_container"
}

variable "adminer_external_port" {
  description = "External port to map to Adminer"
  type        = number
  default     = 8081
}
