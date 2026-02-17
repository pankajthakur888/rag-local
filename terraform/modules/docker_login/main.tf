resource "null_resource" "login" {

  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]

    command = <<EOT
      set -e

      echo "▶ Logging into Docker Hub"

      echo "${var.registry_password}" | docker login \
        --username "${var.registry_username}" \
        --password-stdin

      echo "✔ Login successful"
    EOT
  }
}
