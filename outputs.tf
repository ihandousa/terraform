# Display the ArgoCD namespace after deployment.
output "argocd_namespace" {

  # Read the namespace output from the ArgoCD module.
  value = module.argocd.namespace
}

# Display the NGINX namespace after deployment.
# output "nginx_namespace" {

#   # Read the namespace output from the NGINX module.
#   value = module.nginx_ingress.namespace
# }

# Display the Harbor namespace after deployment.
output "harbor_namespace" {

  # Read the namespace output from the Harbor module.
  value = module.harbor.namespace
}