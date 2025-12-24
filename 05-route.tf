########################## Public rtb ##########################

resource "aws_route_table" "tf_pb_rt" {
  vpc_id = aws_vpc.tf_vpc_01.id

  # default gateway route 
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.tf_igw.id
  }

  tags = {
    Name = "tf_pb_rt"
  }
}

resource "aws_route_table_association" "tf_pb_rt_a" {
  subnet_id      = aws_subnet.tf_pb_a.id
  route_table_id = aws_route_table.tf_pb_rt.id
}

resource "aws_route_table_association" "tf_pb_rt_b" {
  subnet_id      = aws_subnet.tf_pb_b.id
  route_table_id = aws_route_table.tf_pb_rt.id
}

resource "aws_route_table_association" "tf_pb_rt_c" {
  subnet_id      = aws_subnet.tf_pb_c.id
  route_table_id = aws_route_table.tf_pb_rt.id
}



########################## Private rtb ##########################
resource "aws_route_table" "tf_pv_rt" {
  vpc_id = aws_vpc.tf_vpc_01.id

  # default gateway route 
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.tf_nat.id
  }

  tags = {
    Name = "tf_pv_rt"
  }
}

resource "aws_route_table_association" "tf_pv_rt_a" {
  subnet_id      = aws_subnet.tf_pv_a.id
  route_table_id = aws_route_table.tf_pv_rt.id
}

resource "aws_route_table_association" "tf_pv_rt_b" {
  subnet_id      = aws_subnet.tf_pv_b.id
  route_table_id = aws_route_table.tf_pv_rt.id
}

resource "aws_route_table_association" "tf_pv_rt_c" {
  subnet_id      = aws_subnet.tf_pv_c.id
  route_table_id = aws_route_table.tf_pv_rt.id
}