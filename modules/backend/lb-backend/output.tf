output "alb_arn" {
  value = aws_lb.backend-lb.arn
}

output "alb_dns_name" {
  value = aws_lb.backend-lb.dns_name
}

output "alb_target_group_arn" {
  value = aws_lb_target_group.backend-tg.arn
}