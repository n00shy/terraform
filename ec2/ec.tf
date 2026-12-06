resource "aws_instance" "app" {
  ami = "ami-0dbbc5f94779f577b"
  instance_type = "t2.micro"
  associate_public_ip_address = true
  root_block_device {
    volume_size = 8
    volume_type = "gp3"
    delete_on_termination = true
  }
  subnet_id = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.sg.id]
   
  user_data = <<-EOF
              #!/bin/bash
              sudo apt update -y
              sudo apt install nginx -y
              sudo systemctl start nginx
              sudo systemctl enable nginx
              EOF 
  
  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "app"
  }
} 

resource "aws_security_group" "sg" {
    description = "Allow and HTTP and SSH inbound traffic"
    vpc_id = aws_vpc.main.id

    ingress {
        description = "HTTP"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        description = "SSH"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        description = "All traffic"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name = "sg"
    }

}            