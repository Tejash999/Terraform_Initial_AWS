resource "aws_security_group" "Bird-Sg" {
  name        = "Bird-Sg"
  description = "Allow TLS inbound traffic and all outbound traffic"

  tags = {
    Name = "Bird-Sg"
  }
}

# INGRESS RULES 
#Ingress rule to allow SSH from my IP address
resource "aws_vpc_security_group_ingress_rule" "sshfrom_myip" {
  security_group_id = aws_security_group.Bird-Sg.id
  cidr_ipv4         = "0.0.0.0/0" 
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}
#Ingress rule to allow HTTP from anywhere
resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.Bird-Sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

# EGRESS RULES 
# Egress rule to allow all outbound traffic from IPv4 
resource "aws_vpc_security_group_egress_rule" "allow_all_outbound_ipv4" {
  security_group_id = aws_security_group.Bird-Sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

# Egress rule to allow all outbound traffic from IPv6
resource "aws_vpc_security_group_egress_rule" "allow_all_outbound_ipv6" {
  security_group_id = aws_security_group.Bird-Sg.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}




