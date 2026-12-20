variable "region" {
  description = "リージョン"
  type        = string
}

variable "vpc_name" {
  description = "VPC名"
  type        = string
}

variable "vpc_cidr" {
  description = "VPCのCIDR"
  type        = string
}

variable "subnets" {
  description = "サブネットの設定"
  type = map(object({
    cidr_block        = string
    availability_zone = string
    tier              = string
    route_table_name  = string
  }))
}

variable "igw_name" {
  description = "インターネットゲートウェイ名"
  type        = string
}

variable "nat_gateways" {
  description = "NATゲートウェイ名と配置先サブネット名"
  type        = map(string)
}

variable "enable_nat_gateway" {
  description = "NATゲートウェイを作成するか"
  type        = bool
  default     = true
}

variable "route_tables" {
  description = "ルートテーブルの設定"
  type = map(object({
    route_type       = string
    nat_gateway_name = optional(string)
    s3_endpoint      = bool
  }))
}

variable "default_route_cidr" {
  description = "デフォルトルートの送信先CIDR"
  type        = string
}

variable "common_tags" {
  description = "共通タグ"
  type        = map(string)
}

variable "security_groups" {
  description = "セキュリティグループの論理名と実際の名前"
  type        = map(string)
}

variable "security_group_rules" {
  description = "セキュリティグループの通信ルール"
  type = map(object({
    direction      = string
    security_group = string
    port           = number
    cidr_ipv4      = optional(string)
    referenced_sg  = optional(string)
  }))
}

variable "nat_gateway_type" {
  description = "NATゲートウェイの種類"
  type        = string
}

variable "s3_endpoint_type" {
  description = "S3 VPCエンドポイントの種類"
  type        = string
}
