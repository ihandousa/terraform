# Export the Harbor namespace.
output "namespace" {

  # Return the namespace created by this module.
  value = kubernetes_namespace_v1.harbor.metadata[0].name
}

# Export the Harbor Helm release name.
output "release_name" {

  # Return the Helm release name.
  value = helm_release.harbor.name
}

# Export the Harbor Helm release status.
output "release_status" {

  # Return the current Helm release status.
  value = helm_release.harbor.status
}