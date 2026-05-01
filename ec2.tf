#key pair (for login)

resource "aws_key_pair" "my_key" {
  key_name = "terra-key-ec2"
    public_key = file("terra-key-ec2.pub")
}

#VPC & Security group
resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_security_group" {
  name        = "my_security_group"
  description = "Allow SSH and HTTP traffic"
  vpc_id      = aws_default_vpc.default.id

  ingress {
    from_port = 22
    to_port   = 22
    protocol  = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow SSH access from anywhere"
  }

  ingress {
    from_port = 80
    to_port   = 80
    protocol  = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP access from anywhere"
  }

  egress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }

  tags = {
    Name = "my_security_group"
  }
}



#ec2 instance

resource "aws_instance" "my_ec2_instance" {
  ami = "ami-091138d0f0d41ff90" # Ubuntu AMI (HVM), SSD Volume Type
  instance_type = "t2.micro"
  key_name      = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.my_security_group.name]

  root_block_device {
    volume_size = 15
    volume_type = "gp3"
  }


  tags = {
    Name = "MyEC2Instance"
  }
}
