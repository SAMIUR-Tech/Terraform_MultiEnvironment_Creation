
resource "aws_instance" "firstinstance" {
  ami=var.ami_id
  instance_type = var.instance_type//free tier
   
  tags = {
    Name = "${var.my_env}teraaformautomate"
  }

}