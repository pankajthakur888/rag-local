resource "null_resource" "build" {

  triggers = {
    image = "${var.registry}/${var.image_name}:${var.image_tag}"
  }

  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]

    command = <<EOT
      set -e

      FULL_IMAGE="${var.registry}/${var.image_name}:${var.image_tag}"

      echo "▶ Building $FULL_IMAGE"
      docker build -t $FULL_IMAGE ${var.context_path}

      echo "✔ Build completed"
    EOT
  }
}

# resource "null_resource" "docker_build" {

#   triggers = {
#     image        = "${var.image_name}:${var.image_tag}"
#     context_path = var.context_path
#     cluster      = var.k3d_cluster_name
#   }

#   provisioner "local-exec" {
#     interpreter = ["/bin/bash", "-c"]

#     command = <<EOT
#       set -e

#       echo "▶ Building image ${var.image_name}:${var.image_tag}"
#       docker build \
#         -t ${var.image_name}:${var.image_tag} \
#         ${var.context_path}

#       echo "▶ Importing image into k3d cluster ${var.k3d_cluster_name}"
#       k3d image import \
#         ${var.image_name}:${var.image_tag} \
#         -c ${var.k3d_cluster_name}
#     EOT
#   }
# }

# resource "null_resource" "docker_build" {

#   triggers = {
#     image        = "${var.image_name}:${var.image_tag}"
#     context_path = var.context_path
#   }

#   provisioner "local-exec" {
#     interpreter = ["/bin/bash", "-c"]

#     command = <<EOT
#       set -e

#       FULL_IMAGE="pankajthakur888/${var.image_name}:${var.image_tag}"

#       echo "▶ Logging into Docker Hub"
#       echo "${var.dockerhub_password}" | docker login \
#         --username ${var.dockerhub_username} \
#         --password-stdin

#       echo "▶ Building image"
#       docker build \
#         -t $FULL_IMAGE \
#         ${var.context_path}

#       echo "▶ Pushing image"
#       docker push $FULL_IMAGE

#       echo "✔ Image pushed: $FULL_IMAGE"
#     EOT
#   }
# }

#       # k3d image import ${var.image_name}:${var.image_tag} ${var.context_path}
#       # k3d image import localhost:5000/rag-api:local ./../app
# #      docker push ${var.image_name}:${var.image_tag}