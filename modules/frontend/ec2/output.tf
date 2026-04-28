output "frontend_public_ip" {
  value = aws_instance.frontend-ec2.public_ip
}

output "frontend_instance_id" {
  value = aws_instance.frontend-ec2.id
}
output "frontend_instanceid" {
  value = aws_instance.frontend-ec2.id
}