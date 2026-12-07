# Export the ArgoCD namespace.
output "namespace" {

  # Return the namespace created by this module.
  value = kubernetes_namespace_v1.argocd.metadata[0].name
}

# Export the ArgoCD Helm release name.
output "release_name" {

  # Return the Helm release name.
  value = helm_release.argocd.name
}

# Export the ArgoCD release status.
output "release_status" {

  # Return the current Helm release status.
  value = helm_release.argocd.status
}