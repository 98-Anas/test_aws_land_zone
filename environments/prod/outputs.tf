output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.networking.vpc_id
}

output "instance_public_ips" {
  description = "Public IPs of the EC2 instances"
  value       = module.compute.instance_public_ips
}

output "flow_logs_bucket" {
  description = "ARN of the flow logs bucket"
  value       = module.logging.s3_bucket_arn
}
