# Export the NGINX namespace.
output "namespace" {

  # Return the created namespace.
  value = kubernetes_namespace_v1.nginx.metadata[0].name
}

# Export the NGINX Helm release name.
output "release_name" {

  # Return the Helm release name.
  value = helm_release.nginx.name
}

# Export the NGINX Helm release status.
output "release_status" {

  # Return the current release status.
  value = helm_release.nginx.status
}