output "alb_dns_name" {
  description = "Public address of the API: http://<this>/health"
  value       = aws_lb.main.dns_name
}
