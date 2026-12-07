terraform {
  # Define the minimum Terraform CLI version required by this project.
  required_version = ">= 1.10.0"

  # Define all external providers required by this project.
  required_providers {

    # Kubernetes provider for managing Kubernetes resources.
    kubernetes = {
      # Official Terraform Registry provider source.
      source = "hashicorp/kubernetes"

      # Allow compatible versions within the 2.x release line.
      version = "~> 2.38"
    }

    # Helm provider for installing and managing Helm charts.
    helm = {
      # Official Terraform Registry provider source.
      source = "hashicorp/helm"

      # Allow compatible versions within the 3.x release line.
      version = "~> 3.0"
    }
  }
}