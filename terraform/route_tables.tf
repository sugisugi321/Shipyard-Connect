# Application Route Table
resource "aws_route_table" "app" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "shipyard-rt-app"
  }
}

# Connection Route Table
resource "aws_route_table" "connection" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "shipyard-rt-connection"
  }
}

# Database Route Table
resource "aws_route_table" "db" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "shipyard-rt-db"
  }
}
# Application Route Table Association

resource "aws_route_table_association" "app_a" {
  subnet_id      = aws_subnet.app_a.id
  route_table_id = aws_route_table.app.id
}

resource "aws_route_table_association" "app_b" {
  subnet_id      = aws_subnet.app_b.id
  route_table_id = aws_route_table.app.id
}
# Connection Route Table Association

resource "aws_route_table_association" "connection_a" {
  subnet_id      = aws_subnet.connection_a.id
  route_table_id = aws_route_table.connection.id
}

resource "aws_route_table_association" "connection_b" {
  subnet_id      = aws_subnet.connection_b.id
  route_table_id = aws_route_table.connection.id
}

# Database Route Table Association

resource "aws_route_table_association" "db_a" {
  subnet_id      = aws_subnet.db_a.id
  route_table_id = aws_route_table.db.id
}

resource "aws_route_table_association" "db_b" {
  subnet_id      = aws_subnet.db_b.id
  route_table_id = aws_route_table.db.id
}