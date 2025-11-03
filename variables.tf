variable "prenom" {
  type        = string
  description = "Votre prénom (utilisé pour nommer le key pair et le tag)"
  default     = "principe"
}

variable "instance_type" {
  type        = string
  description = "Type d'instance EC2"
  default     = "t3.micro"
}

variable "key_name" {
  type        = string
  description = "Nom du key pair à utiliser (laisser vide pour utiliser devops-<prenom>)"
  default     = ""
}

variable "security_group_name" {
  type        = string
  description = "Nom du security group (laisser vide pour utiliser devops-<prenom>-sg)"
  default     = ""
}

variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "us-east-1"
}
