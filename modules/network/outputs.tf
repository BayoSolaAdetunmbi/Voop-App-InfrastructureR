output "public_subnets" {
  value = [
    aws_subnet.public1.id,
    aws_subnet.public2.id
  ]
}

output "ecs_security_group" {
  value = aws_security_group.ecs_sg.id
}


