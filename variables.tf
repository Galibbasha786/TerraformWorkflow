variable "new_bucket_name"{
    description = "name of new s3 bucket terraform will create"
    type = string
    default = "my-demo-bucket-galib-2026-0089"
}
variable "region"{
   description = "aws region to create resource in"
   type = string
   default = "us-east-1"
}
variable "environment"{
    description = "environment label (dev, staging, production)"
    type= string
    default = "dev"
}
variable "your_name"{
    description = "your name - used in file content"
    type= string
    default = "terraform student"
}

