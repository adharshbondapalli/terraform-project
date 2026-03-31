provider "aws"{
    region="us-east-1"
}
resource "tls_private_key" "mykey"{
    algorithm="RSA"
    rsa_bits = 4096
}
resource "local_file" "nykey1"{
    content = tls_private_key.mykey.private_key_pem
    filename = "mykey.pem"
}
resource "aws_key_pair" "mypair"{
    key_name = "mykey"
    public_key = tls_private_key.mykey.public_key_openssh
}
resource "aws_security_group" "sg"{
    name= "adharshsg"
    ingress{
        from_port = 22
        to_port = 22
        cidr_blocks = ["0.0.0.0/0"]
        protocol= "tcp"
    }
    egress {
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
    protocol    = "-1"
  }

}
/*data "aws_ami" "myami"{
    most_recent = true
    owners=["amazon"]
    filter {
      name="name"
      values = ["amzn2-ami-hvm-*x86_64*"]
    }
}*/
resource "aws_instance" "myinstance"{
    ami= "ami-02dfbd4ff395f2a1b"
    instance_type= var.server_name
    tags={
        description="created ec2 instance"
    }
    key_name = aws_key_pair.mypair.key_name
    vpc_security_group_ids = [aws_security_group.sg.id]
    connection{
        type = "ssh"
        private_key = file("mykey.pem")
        user = "ec2-user"
        host = self.public_ip
    }
    provisioner "remote-exec"{
        inline=["sudo yum install nginx -y"]
    }
}
