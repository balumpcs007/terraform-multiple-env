resource "aws_instance" "terraform" {
  ami           = var.ami_id
  vpc_security_group_ids = [aws_security_group.allow_all.id]
  instance_type = var.instance_type

  tags = merge(
    var.comman_tags,
    {
      Name = "${local.comman_name}-tfvars-multi-environment"
    }
  )
}

# security groups
resource "aws_security_group" "allow_all" {
  name        = "${local.comman_name}-tfvars-multi-environment"
  
egress {
    from_port        = var.egress_from_port
    to_port          = var.egress_to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
  }
ingress {
    from_port        = var.ingress_from_port
    to_port          = var.egress_to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
  }
  tags =  merge(
    var.comman_tags,
    {
      Name = "${local.comman_name}-tfvars-multi-environment"
    }
  )
}