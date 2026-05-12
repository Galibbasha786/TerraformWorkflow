terraform{
    backend "s3" {
        bucket = "terraform-state-galib"
        key = "dev/terraform.tfstate"
        region="us-east-1"
        dynamodb_table="terraform-locks"
        encrypt=true
    }
}