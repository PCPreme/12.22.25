resource "aws_internet_gateway" "tf_igw" {
  vpc_id = aws_vpc.tf_vpc_01.id

  tags = {
    Name = "tf_igw"
  }
}