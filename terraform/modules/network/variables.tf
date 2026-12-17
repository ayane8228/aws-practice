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
  }))
}

variable "common_tags" {
  description = "共通タグ"
  type        = map(string)
}
