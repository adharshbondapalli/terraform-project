resource "aws_s3_bucket" "bucket-lock"{
    bucket="adharsh-bucket-for-state-lock-27"
}
resource "aws_dynamodb_table" "db-table"{
    name="terraform-lock"
    hash_key = "LockID"
    billing_mode = "PAY_PER_REQUEST"
    attribute {
        name="LockID"
        type= "S"
    }
}