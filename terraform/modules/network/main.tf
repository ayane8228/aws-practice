# VPC
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.common_tags, {
    Name = var.vpc_name
  })
}

# サブネット
resource "aws_subnet" "main" {
  for_each = var.subnets

  vpc_id            = aws_vpc.main.id
  cidr_block        = each.value.cidr_block
  availability_zone = each.value.availability_zone

  tags = merge(var.common_tags, {
    Name = each.key
  })
}

# インターネットゲートウェイ
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = merge(var.common_tags, {
    Name = var.igw_name
  })
}

# Elastic IP
resource "aws_eip" "nat" {
  for_each = var.enable_nat_gateway ? var.nat_gateways : {}

  domain = "vpc"

  tags = merge(var.common_tags, {
    Name = "${each.key}-eip"
  })
}

# NATゲートウェイ
resource "aws_nat_gateway" "main" {
  for_each = var.enable_nat_gateway ? var.nat_gateways : {}

  allocation_id     = aws_eip.nat[each.key].id
  subnet_id         = aws_subnet.main[each.value].id
  connectivity_type = var.nat_gateway_type
  depends_on        = [aws_internet_gateway.main]

  tags = merge(var.common_tags, {
    Name = each.key
  })
}

# ルートテーブル
resource "aws_route_table" "main" {
  for_each = var.route_tables

  vpc_id = aws_vpc.main.id

  tags = merge(var.common_tags, {
    Name = each.key
  })
}

# インターネットゲートウェイ向けルート
resource "aws_route" "public" {
  for_each = {
    for name, table in var.route_tables :
    name => table if table.route_type == "igw"
  }

  route_table_id         = aws_route_table.main[each.key].id
  destination_cidr_block = var.default_route_cidr
  gateway_id             = aws_internet_gateway.main.id
}

# NATゲートウェイ向けルート
resource "aws_route" "app" {
  for_each = {
    for name, table in var.route_tables :
    name => table
    if var.enable_nat_gateway && table.route_type == "nat"
  }

  route_table_id         = aws_route_table.main[each.key].id
  destination_cidr_block = var.default_route_cidr
  nat_gateway_id         = aws_nat_gateway.main[each.value.nat_gateway_name].id
}

# サブネットとルートテーブルの関連付け
resource "aws_route_table_association" "main" {
  for_each = var.subnets

  subnet_id      = aws_subnet.main[each.key].id
  route_table_id = aws_route_table.main[each.value.route_table_name].id
}

# S3 VPCエンドポイント
resource "aws_vpc_endpoint" "s3" {
  vpc_id            = aws_vpc.main.id
  service_name      = "com.amazonaws.${var.region}.s3"
  vpc_endpoint_type = var.s3_endpoint_type

  route_table_ids = [
    for name, table in var.route_tables :
    aws_route_table.main[name].id if table.s3_endpoint
  ]

  tags = var.common_tags
}
