output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.networking.vpc_id
}

output "instance_id" {
  description = "ID of the EC2 instance"
  value       = module.compute.instance_id
}

output "security_group_id" {
  description = "ID of the web server security group"
  value       = module.compute.security_group_id
}

output "elastic_ip" {
  description = "Elastic IP address of the web server"
  value       = module.compute.elastic_ip
}

output "application_url" {
  description = "URL of the deployed web application"
  value       = module.compute.application_url
}

output "s3_bucket_name" {
  description = "Name of the S3 storage bucket"
  value       = aws_s3_bucket.main.bucket
}