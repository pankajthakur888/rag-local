resource "null_resource" "push" {

  triggers = {
    image = "${var.registry}/${var.image_name}:${var.image_tag}"
  }

  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]

    command = <<EOT
      set -e

      FULL_IMAGE="${var.registry}/${var.image_name}:${var.image_tag}"

      echo "▶ Pushing $FULL_IMAGE"
      docker push $FULL_IMAGE

      echo "✔ Push completed"
    EOT
  }
}
