output "instance_public_ip" {
    description = "The public Ip address of teh server"
    value       = aws_instance.Demo-project-ec2.public_ip
  
}

output "instance_url" {
    description = "The URL to access ngnix server"
    value = "http://${aws_instance.Demo-project-ec2.public_ip}"
    
  
}