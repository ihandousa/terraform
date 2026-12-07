# Define the Kubernetes namespace for Harbor.
variable "namespace" {

  # Explain the purpose of this variable.
  description = "Namespace where Harbor will be installed."

  # Accept a string value.
  type = string
}