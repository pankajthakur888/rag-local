terraform {
  required_version = ">= 1.5.0"

  required_providers {
    k3d = {
      source  = "sneakybugs/k3d"
      version = "1.0.1"
    }

    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 3.0.0"
    }

    helm = {
      source  = "hashicorp/helm"
      version = ">= 3.0.0"
    }
  }
}

provider "kubernetes" {
  host                   = k3d_cluster.rag.host
  client_certificate     = base64decode(k3d_cluster.rag.client_certificate)
  client_key             = base64decode(k3d_cluster.rag.client_key)
  cluster_ca_certificate = base64decode(k3d_cluster.rag.cluster_ca_certificate)
}

provider "helm" {
  kubernetes = {
    host                   = k3d_cluster.rag.host
    client_certificate     = base64decode(k3d_cluster.rag.client_certificate)
    client_key             = base64decode(k3d_cluster.rag.client_key)
    cluster_ca_certificate = base64decode(k3d_cluster.rag.cluster_ca_certificate)
  }
}



