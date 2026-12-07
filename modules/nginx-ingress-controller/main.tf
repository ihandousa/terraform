# Create the Kubernetes namespace for NGINX.
resource "kubernetes_namespace_v1" "nginx" {

  # Define namespace metadata.
  metadata {

    # Set the namespace name.
    name = var.namespace
  }
}

# Install NGINX Ingress Controller using Helm.
resource "helm_release" "nginx" {

  # Define the Helm release name.
  name = "nginx-ingress"

  # Define the official ingress-nginx Helm repository.
  repository = "https://kubernetes.github.io/ingress-nginx"

  # Specify the Helm chart name.
  chart = "ingress-nginx"

  # Install the chart into the NGINX namespace.
  namespace = kubernetes_namespace_v1.nginx.metadata[0].name

  # Do not create the namespace again.
  create_namespace = false

  # Wait until the resources become ready.
  wait = true

  # Set the maximum deployment timeout to 10 minutes.
  timeout = 600

  # Configure NGINX Helm chart values.
  values = [

    # Convert Terraform configuration into YAML.
    yamlencode({

      # Configure the NGINX controller.
      controller = {

        # Set the number of controller replicas.
        replicaCount = var.replicas

        # Configure the controller service.
        service = {

          # Use NodePort for local Kubernetes access.
          type = "NodePort"

          # Configure external node ports.
          nodePorts = {

            # Expose HTTP through NodePort 30080.
            http = 30080

            # Expose HTTPS through NodePort 30443.
            https = 30443
          }
        }
      }
    })
  ]
}