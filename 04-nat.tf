resource "aws_eip" "tf_eip" {
  domain = "vpc"

  tags = {
    Name = "tf_eip_for_nat"
  }

  depends_on = [aws_internet_gateway.tf_igw] # explict dependency 
}

resource "aws_nat_gateway" "tf_nat" {
  allocation_id = aws_eip.tf_eip.id # implict dependency for eip
  subnet_id     = aws_subnet.tf_pb_a.id

  tags = {
    Name = "tf_nat"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.tf_igw]
}