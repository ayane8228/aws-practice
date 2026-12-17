output "vpc_id" {
  description = "VPCのID"
  value       = aws_vpc.main.id
}

output "subnet_ids" {
  description = "サブネットのID"
  value = {
    for name, subnet in aws_subnet.main :
    name => subnet.id
  }
}
