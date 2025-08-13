 resource "aws_dynamodb_table" "mytabledynamodbsamiur" {
   name = "dynamodbtable"
   billing_mode = "PAY_PER_REQUEST"
   hash_key = "id"

   attribute {
     name = "id"
     type = "S"
   }
 }