# Create the Kubernetes namespace for ArgoCD.
resource "kubernetes_namespace_v1" "argocd" {

  # Define namespace metadata.
  metadata {

    # Set the namespace name from the module input.
    name = var.namespace
  }
}

# Install ArgoCD using the official Argo Helm chart.
resource "helm_release" "argocd" {

  # Define the Helm release name.
  name = "argocd"

  # Define the official ArgoCD Helm repository.
  repository = "https://argoproj.github.io/argo-helm"

  # Specify the Helm chart name.
  chart = "argo-cd"

  # Install the chart into the created namespace.
  namespace = kubernetes_namespace_v1.argocd.metadata[0].name

  # Do not create the namespace again because Terraform manages it.
  create_namespace = false

  # Wait for Kubernetes resources to become ready.
  wait = true

  # Set the maximum deployment timeout to 10 minutes.
  timeout = 600

  # Configure ArgoCD Helm chart values.
  values = [

    # Convert the Terraform configuration into YAML.
    yamlencode({

      # Configure the ArgoCD server component.
      server = {

        # Set the number of ArgoCD server replicas.
        replicas = 1

        # Configure the ArgoCD server ingress.
        ingress = {

          # Enable ingress access.
          enabled = true

          # Use the NGINX Ingress Controller.
          ingressClassName = "nginx"

          # Define the hostname used to access ArgoCD.
          hosts = ["argocd.local"]
        }
      }
    })
  ]
}