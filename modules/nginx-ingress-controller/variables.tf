# Define the Kubernetes namespace for NGINX.
variable "namespace" {

  # Explain the purpose of this variable.
  description = "Namespace where NGINX Ingress Controller will be installed."

  # Accept a string value.
  type = string
}

# Define the number of NGINX controller replicas.
variable "replicas" {

  # Explain the purpose of this variable.
  description = "Number of NGINX Ingress Controller replicas."

  # Accept a numeric value.
  type = number

  # Use one replica by default for the local environment.
  default = 1
}