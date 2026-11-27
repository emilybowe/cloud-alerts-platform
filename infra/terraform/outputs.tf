output "vpc_id" {
  description = "ID of the VPC"
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value = module.vpc.public_subnets
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value = module.vpc.private_subnets
}

output "repository_url" {
  description = "ECR URL for docker push and the ECS task image"
  value       = aws_ecr_repository.ecr.repository_url
}

output "endpoint_address" {
  description = "RDS hostname for the JDBC URL"
  value       = aws_db_instance.db.address
}

output "port" {
  description = "RDS port"
  value       = aws_db_instance.db.port
}

output "secret_manager_secret_arn" {
  description = "Secrets Manager ARN holding the RDS master password"
  value       = aws_db_instance.db.master_user_secret[0].secret_arn
}
