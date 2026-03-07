resource "aws_vpc" "main" {
  cidr_block       = var.cidr_block
  instance_tenancy = "default"
  enable_dns_hostnames = true

  tags = local.vpc_final_tags
}

resource "aws_internet_gateway" "gateway" {
  vpc_id = aws_vpc.main.id
  
  tags= local.igw_final_tags
}

resource "aws_subnet" "public_subnet" {
  count=length(var.public_subnet_cidr_block)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.var.public_subnet_cidr_block[count.index]
  availability_zone = local.az_names[count.index]
   
    tags = merge (
   local.common_tags, {
   
   Name = "${var.project}-${var.environment}-public-${local.az_names[count.index]}" #roboshop-dev-public-us-east-1a

   },
   var.public_subnet_tags
  )
}

resource "aws_subnet" "private_subnet" {
  count=length(var.private_subnet_cidr_block)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.private_subnet_cidr_block[count.index]
  availability_zone = local.az_names[count.index]
   
    tags = merge (
   local.common_tags, {
   
   Name = "${var.project}-${var.environment}-private-${local.az_names[count.index]}" #roboshop-dev-public-us-east-1a

   },
   var.private_subnet_tags
  )
}

resource "aws_subnet" "database_subnet" {
  count=length(var.datbase_subnet_cidr_block)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.datbase_subnet_cidr_block[count.index]
  availability_zone = local.az_names[count.index]
   
    tags = merge (
   local.common_tags, {
   
   Name = "${var.project}-${var.environment}-private-${local.az_names[count.index]}" #roboshop-dev-public-us-east-1a

   },
   var.database_subnet_tags
  )
}