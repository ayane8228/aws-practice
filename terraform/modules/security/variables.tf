variable "vpc_id" {
  description = "VPCのID"
  type        = string
}

variable "subnet_ids" {
  description = "サブネットのID"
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

variable "common_tags" {
  description = "共通タグ"
  type        = map(string)
}
