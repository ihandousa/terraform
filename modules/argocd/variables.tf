# Define the Kubernetes namespace for ArgoCD.
variable "namespace" {

  # Explain the purpose of this variable.
  description = "Namespace where ArgoCD will be installed."

  # Accept a string value.
  type = string
}