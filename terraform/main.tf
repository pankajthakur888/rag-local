module "docker_login" {
  source = "./modules/docker_login"

  registry_username = var.registry_username
  registry_password = var.registry_password
}

module "docker_build" {
  source = "./modules/docker_build"

  registry     = var.registry
  image_name   = var.image_name
  image_tag    = var.image_tag
  context_path = var.context_path

  depends_on = [module.docker_login]
}

module "docker_push" {
  source = "./modules/docker_push"

  registry   = var.registry
  image_name = var.image_name
  image_tag  = var.image_tag

  depends_on = [module.docker_build]
}