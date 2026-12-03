resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr
  tags       = { Name = "vpc-demo" }
}

resource "aws_subnet" "all" {
  for_each   = var.subnets
  vpc_id     = aws_vpc.main.id
  cidr_block = each.value
  tags       = { Name = "subnet-${each.key}" }
}


resource "aws_s3_bucket" "data" {
  bucket = "asmae-demo-bucket-001"
}
