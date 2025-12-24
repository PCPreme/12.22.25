########################## Public subnets ##########################


resource "aws_subnet" "tf_pb_a" {
  vpc_id = aws_vpc.tf_vpc_01.id
  # step 1: make VPC
  # step 2: get VPC ID
  # step 3: add VPC ID into vpc_id argument in this subnet 
  # which VPC to create subnet in

  cidr_block              = "10.77.1.0/24"
  availability_zone       = "us-east-1a" # specify AZ 
  map_public_ip_on_launch = true         # allow public IPs to be assigned 

  tags = {
    Name = "tf_pb_sub_us-east-1a"
  }
}


resource "aws_subnet" "tf_pb_b" {
  vpc_id                  = aws_vpc.tf_vpc_01.id
  cidr_block              = "10.77.2.0/24"
  availability_zone       = "us-east-1b" # specify AZ 
  map_public_ip_on_launch = true         # allow public IPs to be assigned 

  tags = {
    Name = "tf_pb_sub_us-east-1b"
  }
}


resource "aws_subnet" "tf_pb_c" {
  vpc_id                  = aws_vpc.tf_vpc_01.id
  cidr_block              = "10.77.3.0/24"
  availability_zone       = "us-east-1c" # specify AZ 
  map_public_ip_on_launch = true         # allow public IPs to be assigned 

  tags = {
    Name = "tf_pb_sub_us-east-1c"
  }
}







########################## Private subnets ##########################

resource "aws_subnet" "tf_pv_a" {
  vpc_id                  = aws_vpc.tf_vpc_01.id
  cidr_block              = "10.77.11.0/24"
  availability_zone       = "us-east-1a" # specify AZ 
  map_public_ip_on_launch = false

  tags = {
    Name = "tf_pv_sub_us-east-1a"
  }
}


resource "aws_subnet" "tf_pv_b" {
  vpc_id                  = aws_vpc.tf_vpc_01.id
  cidr_block              = "10.77.12.0/24"
  availability_zone       = "us-east-1b" # specify AZ 
  map_public_ip_on_launch = false
  tags = {
    Name = "tf_pv_sub_us-east-1b"
  }
}


resource "aws_subnet" "tf_pv_c" {
  vpc_id                  = aws_vpc.tf_vpc_01.id
  cidr_block              = "10.77.13.0/24"
  availability_zone       = "us-east-1c" # specify AZ 
  map_public_ip_on_launch = false

  tags = {
    Name = "tf_pv_sub_us-east-1c"
  }
}