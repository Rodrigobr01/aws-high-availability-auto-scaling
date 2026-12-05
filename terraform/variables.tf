variable "region" {
  type    = string
  default = "us-west-2"
}
variable "vpc_id" {
  type = string
}
variable "public_subnet_ids" {
  type = list(string)
  validation {
    condition     = length(distinct(var.public_subnet_ids)) == 2
    error_message = "Informe duas sub-redes públicas distintas."
  }
}
variable "private_subnet_ids" {
  type = list(string)
  validation {
    condition     = length(distinct(var.private_subnet_ids)) == 2
    error_message = "Informe duas sub-redes privadas distintas."
  }
}
variable "ami_id" {
  type        = string
  description = "AMI própria x86_64 com aplicação HTTP pronta na porta 80."
}
variable "allowed_http_cidr" {
  type        = string
  description = "CIDR autorizado a acessar o ALB; prefira seu IP /32."
}
