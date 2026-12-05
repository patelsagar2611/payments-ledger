output "alb_dns_name" {
  description = "Public address of the API: http://<this>/health"
  value       = aws_lb.main.dns_name
}

output "public_subnet_ids" {
  description = "Subnets for one-off tasks (aws ecs run-task --network-configuration)"
  value       = [aws_subnet.public_a.id, aws_subnet.public_b.id]
}

output "task_security_group_id" {
  description = "Security group for one-off tasks; RDS accepts 5432 only from this group"
  value       = aws_security_group.task.id
}
