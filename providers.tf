# Configure the Kubernetes provider.
provider "kubernetes" {

  # Read Kubernetes cluster connection details from kubeconfig.
  config_path = pathexpand(var.kubeconfig_path)
}

# Configure the Helm provider.
provider "helm" {

  # Configure the Kubernetes connection used by Helm.
  kubernetes = {
    # Use the same kubeconfig file used by Kubernetes provider.
    config_path = pathexpand(var.kubeconfig_path)
  }
}