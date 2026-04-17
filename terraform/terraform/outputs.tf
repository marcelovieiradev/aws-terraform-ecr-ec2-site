output "instance_public_ip" {
  value = aws_instance.website_server.public_ip
}

output "ecr_repository_url" {
  value = aws_ecr_repository.site_repo.repository_url
}