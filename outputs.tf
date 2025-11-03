output "instance_id" {
  description = "ID de l'instance EC2 créée"
  value       = aws_instance.myec2.id
}

output "public_ip" {
  description = "IP publique associée (Elastic IP)"
  value       = aws_eip.public_ip.public_ip
}

output "public_dns" {
  description = "DNS public de l'instance (si disponible)"
  value       = aws_instance.myec2.public_dns
  depends_on  = [aws_instance.myec2]
}
