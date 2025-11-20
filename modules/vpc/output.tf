output "vpc_id" {
  value = aws_vpc.vpc_main.id
}

output "public_subnet_ids" {
  value = [for s in aws_subnet.public_subnet : s.id]
}


output "igw_id" {
  value = aws_internet_gateway.igw.id
}

output "public_rt" {
  value = aws_route_table.public_rt.id
}

