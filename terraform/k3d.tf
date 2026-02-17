# Create k3d Cluster

resource "k3d_cluster" "rag" {
  name = "rag-local"

  k3d_config = <<EOF
apiVersion: k3d.io/v1alpha4
kind: Simple

ports:
  - port: 8080:80
    nodeFilters:
      - loadbalancer

registries:
  create:
    name: dev
    hostPort: "5000"

  mirrors:
    "localhost:5000":
      endpoint:
        - "http://k3d-dev-registry:5000"
EOF
}

# Wait for Kubernetes Cluster to be Ready

resource "null_resource" "wait_for_cluster" {
  depends_on = [k3d_cluster.rag]

  provisioner "local-exec" {
    interpreter = ["/bin/bash", "-c"]
    command     = "kubectl wait --for=condition=Ready nodes --all --timeout=120s"
  }
}
