terraform {
backend "s3"{
    bucket = "adharsh-bucket-for-state-lock-27"
    key="test/terraform.tfstate"
    region="us-east-1"
    dynamodb_table = "terraform-lock"
}
}