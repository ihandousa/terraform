# Define the Kubernetes kubeconfig file location.
variable "kubeconfig_path" {

  # Explain the purpose of this variable.
  description = "Path to the Kubernetes kubeconfig file."

  # Define the variable data type.
  type = string

  # Default kubeconfig location for the current Linux user.
  default = "~/.kube/config"
}

# Define the ArgoCD namespace.
variable "argocd_namespace" {

  # Describe the namespace variable.
  description = "Kubernetes namespace for ArgoCD."

  # Namespace must be a string.
  type = string

  # Default namespace.
  default = "argocd"
}

# Define the NGINX Ingress Controller namespace.
# variable "nginx_namespace" {

#   # Describe the namespace variable.
#   description = "Kubernetes namespace for NGINX Ingress Controller."

#   # Namespace must be a string.
#   type = string

#   # Default namespace.
#   default = "ingress-nginx"
# }

# Define the Harbor namespace.
variable "harbor_namespace" {

  # Describe the namespace variable.
  description = "Kubernetes namespace for Harbor."

  # Namespace must be a string.
  type = string

  # Default namespace.
  default = "harbor"
}