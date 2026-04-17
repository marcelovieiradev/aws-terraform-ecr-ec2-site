variable "aws_region" {
  description = "Região AWS"
  type        = string
  default     = "us-east-1"
}

variable "ami_id" {
  description = "AMI da EC2"
  type        = string
  default     = "ami-0ea87431b78a82070"
}

variable "instance_type" {
  description = "Tipo da instância"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Nome da key pair da EC2"
  type        = string
  default     = "chave-site-prod"
}

variable "vpc_id" {
  description = "ID da VPC"
  type        = string
  default     = "vpc-011bae919f5c506fb"
}

variable "my_ip" {
  description = "Seu IP para liberar SSH"
  type        = string
  default     = "131.72.46.28/32"
}

variable "ecr_repository_name" {
  description = "Nome do repositório ECR"
  type        = string
  default     = "site-prod"
}

variable "instance_profile_name" {
  description = "Instance profile da EC2"
  type        = string
  default     = "ECR-EC2-Role"
}