resource "aws_lb_target_group" "backend-tg" {
  name     = var.target_group_name
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id
}

resource "aws_lb" "backend-lb" {
  name               = var.alb_name
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.security_group_id]
  subnets            = var.subnets

  tags = {
    Name = var.alb_name
  }
  depends_on = [aws_lb_target_group.backend-tg]
}

resource "aws_lb_listener" "backend" {
  load_balancer_arn = aws_lb.backend-lb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.backend-tg.arn
  }
  depends_on = [aws_lb_target_group.backend-tg]
}