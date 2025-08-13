//key pair

resource "aws_key_pair" "keypairs" {
    key_name = "terra-key"
    public_key = file("E:\\NewProject_Terraform\\terra-key.pub")
  
}




//security group
resource "aws_security_group" "terraformsecuritygroup" {
  name="allow tls"
  description="this is for communication from outside/inside  "
  vpc_id = aws_default_vpc.name.id
//incoming 
  ingress {
    description = "this is for ssh (secure shell )"
    to_port = 22
    from_port = 22
    protocol = "tcp" # transmition control protocl
    cidr_blocks = ["0.0.0.0/0"]
  }
  //outgoing
  egress {
    description = "this is for ssh (secure shell )"
    to_port = 0
    from_port = 0
    protocol = "-1" 
    cidr_blocks = ["0.0.0.0/0"]
  }
}



//vpc

resource "aws_default_vpc" "name" {
  
}



//instance 

resource "aws_instance" "firstinstance" {
  ami=var.ami_id
  instance_type = "t2.micro"//free tier
  key_name = aws_key_pair.keypairs.key_name
  security_groups = [aws_security_group.terraformsecuritygroup.name]
}


