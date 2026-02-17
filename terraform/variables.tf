variable "registry" {
  description = "Container registry namespace (e.g. DockerHub username)"
  type        = string
}

variable "image_name" {
  description = "Docker image name"
  type        = string
}

variable "image_tag" {
  description = "Docker image tag"
  type        = string
}

variable "context_path" {
  description = "Path to Docker build context"
  type        = string
}

variable "registry_username" {
  type = string
}

variable "registry_password" {
  type      = string
  sensitive = true
}
