resource "aws_s3_bucket" "bucketsss" {
  bucket="${var.my_env}bucketname"

  tags={
    Name="${var.my_env}samiurTerraformBVucket"
    environment=var.my_env
  }
}