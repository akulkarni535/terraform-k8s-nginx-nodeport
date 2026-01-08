module "kubernetes" {
    source = "../kubernetes"
    name = "simple-webapp"
    image = "nginx:alpine"
    replicas = 2
    container_port = 80
}



provider "kubernetes" {
    config_path = "~/.kube/config"
    config_context = "docker-desktop" 
}