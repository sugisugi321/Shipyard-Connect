# Route 53 Private Hosted Zone

resource "aws_route53_zone" "private" {
  name = "shipyard.internal"

  vpc {
    vpc_id = aws_vpc.main.id
  }

  tags = {
    Name = "shipyard-dev-private-zone"
  }
}


# Internal ALB Alias Record

resource "aws_route53_record" "app" {
  zone_id = aws_route53_zone.private.zone_id
  name    = "shipyard.internal"
  type    = "A"

  alias {
    name                   = aws_lb.main.dns_name
    zone_id                = aws_lb.main.zone_id
    evaluate_target_health = true
  }
}
