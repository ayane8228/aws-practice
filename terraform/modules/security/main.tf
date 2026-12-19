# セキュリティグループ
resource "aws_security_group" "main" {
  for_each = var.security_groups

  name        = each.value
  description = "Security group for ${each.key}"
  vpc_id      = var.vpc_id

  tags = merge(var.common_tags, {
    Name = each.key
  })
}

# インバウンドルール
resource "aws_vpc_security_group_ingress_rule" "main" {
  for_each = {
    for name, rule in var.security_group_rules :
    name => rule if rule.direction == "ingress"
  }

  security_group_id = aws_security_group.main[each.value.security_group].id

  ip_protocol = "tcp"
  from_port   = each.value.port
  to_port     = each.value.port

  cidr_ipv4 = each.value.cidr_ipv4

  referenced_security_group_id = (
    each.value.referenced_sg != null
    ? aws_security_group.main[each.value.referenced_sg].id
    : null
  )

  tags = var.common_tags
}

# アウトバウンドルール
resource "aws_vpc_security_group_egress_rule" "main" {
  for_each = {
    for name, rule in var.security_group_rules :
    name => rule if rule.direction == "egress"
  }

  security_group_id = aws_security_group.main[each.value.security_group].id

  ip_protocol = "tcp"
  from_port   = each.value.port
  to_port     = each.value.port

  cidr_ipv4 = each.value.cidr_ipv4

  referenced_security_group_id = (
    each.value.referenced_sg != null
    ? aws_security_group.main[each.value.referenced_sg].id
    : null
  )

  tags = var.common_tags
}
