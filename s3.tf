resource "aws_s3_bucket" "bucketsss" {
  bucket=var.buckets31

  tags={
    Name="samiurTerraformBVucket"
  }
}