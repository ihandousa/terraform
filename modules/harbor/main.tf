# Create the Kubernetes namespace for Harbor.
resource "kubernetes_namespace_v1" "harbor" {

  # Define namespace metadata.
  metadata {

    # Set the namespace name.
    name = var.namespace
  }
}

# Install Harbor using the official Harbor Helm chart.
resource "helm_release" "harbor" {

  # Define the Helm release name.
  name = "harbor"

  # Define the official Harbor Helm repository.
  repository = "https://helm.goharbor.io"

  # Specify the Helm chart name.
  chart = "harbor"

  # Install the chart into the Harbor namespace.
  namespace = kubernetes_namespace_v1.harbor.metadata[0].name

  # Do not create the namespace again.
  create_namespace = false

  # Wait for the Kubernetes resources to become ready.
  wait = true

  # Set the maximum deployment timeout to 15 minutes.
  timeout = 900

  # Configure Harbor Helm chart values.
  values = [

    # Convert Terraform configuration into YAML.
    yamlencode({

      # Configure Harbor's external URL.
      externalURL = "http://harbor.local"

      # Configure Harbor exposure settings.
      expose = {

        # Expose Harbor through Kubernetes Ingress.
        type = "ingress"

        # Configure ingress settings.
        ingress = {

          # Use NGINX as the ingress class.
          className = "nginx"

          # Define Harbor's core hostname.
          hosts = {
            core = "harbor.local"
          }
        }

        # Disable TLS for the initial local lab.
        tls = {
          enabled = false
        }
      }

      # Configure Harbor persistent storage.
      persistence = {

        # Enable persistent volume claims.
        enabled = true
      }
    })
  ]
}