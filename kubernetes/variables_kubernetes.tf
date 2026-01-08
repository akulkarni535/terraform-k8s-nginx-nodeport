variable "name" {type = string}
variable "replicas" {type = number}
variable "image" {type = string}
variable "container_port" {type = number}
variable "environment_variable" {
    type = map(string)
    default = {}
}

