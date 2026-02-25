data "aws_ami" "ubuntu" {

  most_recent = true

  owners = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}


resource "aws_instance" "frontend" {

  ami = data.aws_ami.ubuntu.id

  instance_type = var.instance_type

  key_name = aws_key_pair.book_key.key_name

  vpc_security_group_ids = [aws_security_group.frontend_sg.id]

  tags = {
    Name = "book-frontend"
  }
}



resource "aws_instance" "backend" {

  ami = data.aws_ami.ubuntu.id

  instance_type = var.instance_type

  key_name = aws_key_pair.book_key.key_name

  vpc_security_group_ids = [aws_security_group.backend_sg.id]

  tags = {
    Name = "book-backend"
  }
}



resource "aws_db_instance" "mysql" {

  allocated_storage = 20

  engine = "mysql"

  engine_version = "8.0"

  instance_class = "db.t3.micro"

  db_name = "bookdb"

  username = "admin"

  password = "Password123!"

  skip_final_snapshot = true

  publicly_accessible = false

}