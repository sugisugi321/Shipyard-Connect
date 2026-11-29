resource "aws_ec2_client_vpn_endpoint" "main" {
  description = "shipyard-dev-client-vpn"

  server_certificate_arn = var.vpn_certificate_arn
  client_cidr_block      = "172.20.0.0/20"

  vpc_id = aws_vpc.main.id

  security_group_ids = [
    aws_security_group.vpn.id
  ]

  transport_protocol = "udp"
  vpn_port           = 443
  split_tunnel       = true

  dns_servers = ["10.0.0.2"]

  authentication_options {
    type                       = "certificate-authentication"
    root_certificate_chain_arn = var.vpn_certificate_arn
  }

  connection_log_options {
    enabled               = true
    cloudwatch_log_group  = aws_cloudwatch_log_group.vpn.name
    cloudwatch_log_stream = aws_cloudwatch_log_stream.vpn.name
  }

  tags = {
    Name = "shipyard-dev-client-vpn"
  }
}

# Client VPN Authorization Rules

resource "aws_ec2_client_vpn_authorization_rule" "connection" {
  for_each = {
    connection_a = aws_subnet.connection_a.cidr_block
    connection_b = aws_subnet.connection_b.cidr_block
    dns          = "10.0.0.2/32"
  }

  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.main.id
  target_network_cidr    = each.value
  authorize_all_groups   = true
}


# Client VPN Network Association

resource "aws_ec2_client_vpn_network_association" "connection_a" {
  client_vpn_endpoint_id = aws_ec2_client_vpn_endpoint.main.id
  subnet_id              = aws_subnet.connection_a.id
}