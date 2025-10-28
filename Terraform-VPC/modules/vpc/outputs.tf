output "vpc_id" {
  value = aws_vpc.my_vpc.id
}

output "subnet-ids" {
  value = aws_subnet.subnets.*.id
}