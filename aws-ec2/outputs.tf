output "aws_instance_id" {
  description = "The ID of the launched AWS EC2 instance"
  value       = aws_instance.servers_created.id
  
}