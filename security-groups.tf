resource "aws_security_group" "worker_node_sg" {
  name_prefix = "worker_node_security_group"
  vpc_id      = module.vpc.vpc_id

}

resource "aws_security_group_rule" "ingress" {
  description       = "allow inbound traffic from eks"
  from_port         = 0
  protocol          = "-1"
  to_port           = 0
  type              = "ingress"
  security_group_id = aws_security_group.worker_node_sg.id
  cidr_blocks = [
    "10.0.0.0/8",
    "172.16.0.0/12",
    "192.168.0.0/16"

  ]

}

resource "aws_security_group_rule" "egress" {
  description       = "allow outbound traffic to anywhere"
  from_port         = 0
  protocol          = "-1"
  to_port           = 0
  type              = "egress"
  security_group_id = aws_security_group.worker_node_sg.id
  cidr_blocks       = ["0.0.0.0/0"]

}