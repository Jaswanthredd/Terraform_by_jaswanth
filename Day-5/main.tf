provider "aws" {
    region = "us-east-1"
}
variable "mycidr" {
    default = "10.0.0.0/16"
  
}
resource "aws_key_pair" "my-key" {
    key_name = "Jaswanth-key"
    public_key = file("/Users/jaswanththathireddy/.ssh/id_rsa.pub")
} 


resource "aws_vpc" "my-vpc" {
    cidr_block = var.mycidr
  
}
resource "aws_subnet" "my-sub" {
    vpc_id = aws_vpc.my-vpc.id
    cidr_block = "10.0.0.0/24"
    availability_zone = "us-east-1a"
    map_public_ip_on_launch = true
}
resource "aws_internet_gateway" "my-ig" {
    vpc_id = aws_vpc.my-vpc.id  
}
resource "aws_route_table" "my-table" {
    vpc_id = aws_vpc.my-vpc.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my-ig.id
    }
  
}
resource "aws_route_table_association" "RTA" {
    route_table_id = aws_route_table.my-table.id
    subnet_id = aws_subnet.my-sub.id
  
}
resource "aws_security_group" "my-sg" {
    name = "My-sg"
    vpc_id = aws_vpc.my-vpc.id

    ingress {
        description = "Http from VPC"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = [ "0.0.0.0/0" ]
    }
    ingress {
        description = "SSH from user"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
        Name="My-sg"

    }
  
}

resource "aws_instance" "my_instance" {
    ami = "ami-0ecb62995f68bb549"
    instance_type = "t3.micro"
    key_name = aws_key_pair.my-key.key_name
    vpc_security_group_ids = [ aws_security_group.my-sg.id ]
    subnet_id = aws_subnet.my-sub.id
    tags = {
      Name ="Jaswanth_Instance"
    }

    connection {
      type = "ssh"
      user = "ubuntu"
      private_key = file("/Users/jaswanththathireddy/.ssh/id_rsa")
      host = self.public_ip
      timeout     = "2m"
    }
    provisioner "file" {
        source = "app.py"
        destination = "/home/ubuntu/app.py"

    }
    provisioner "remote-exec" {
        inline = [ 
            "echo 'Welcome to the home of jaswanths ubuntu'",
            "sudo apt update -y",
            "sudo apt-get install -y python3-pip",
            "sudo apt install python3-flask -y",
            "cd /home/ubuntu && sudo python3 app.py &"
        ]

      
    }
    

  
}