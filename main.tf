# Deploy the NGINX Ingress Controller module.
# module "nginx_ingress" {

#   # Specify the local module directory.
#   source = "./modules/nginx-ingress-controller"

#   # Pass the namespace to the child module.
#   namespace = var.nginx_namespace
# }

# Deploy the ArgoCD module.
module "argocd" {

  # Specify the local module directory.
  source = "./modules/argocd"

  # Pass the namespace to the child module.
  namespace = var.argocd_namespace

  # Ensure NGINX is installed before ArgoCD.
  depends_on = [
    module.nginx_ingress
  ]
}

# Deploy the Harbor module.
module "harbor" {

  # Specify the local module directory.
  source = "./modules/harbor"

  # Pass the namespace to the child module.
  namespace = var.harbor_namespace

  # Ensure NGINX is installed before Harbor.
  depends_on = [
    module.nginx_ingress
  ]
}