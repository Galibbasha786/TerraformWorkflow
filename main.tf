terraform{
    required_providers{
        aws={
            source="hashicorp/aws"
        }
    }
}

#tell terraform which aws region to use
provider "aws"{
    region=var.region
}
resource "aws_s3_bucket" "my_bucket"{
    bucket=var.new_bucket_name
    tags={
        Name=var.new_bucket_name
        Environment=var.Environment
        ManagedBy="Terraform"
        CreatedBy=var.your_name
    }
}
resource "aws_s3_bucket_public_access_block" "my_bucket_access"{
    bucket =aws_s3_bucket.my_bucket.id
    block_public_acls=true
    block_public_policy=true
    ignore_public_acls=true
    restrict_public_buckets=true
}
resource "aws_s3_bucket_versioning" "my_bucket_versioning"{
    bucket=aws_s3_bucket.my_bucket.id
    versioning_configuration{
        status="Enabled"
    }
}
resource "aws_s3_object" "readme"{
    bucket=aws_s3_bucket.ny_bucket.id
    key="README.txt"
    content="Hello this file is created by ${var.your_name} using terraform"
    tags{
        ManagedBy="Terraform"
    }
}
resource "aws_s3_object" "config"{
    bucket=aws_s3_bucket.ny_bucket.id
    key="config/settings.txt"
    content="ENVIRONMENT=${var.environment}\nREGION=${var.region}\nBUCKET=${var.new_bucket_name}\nAuthor=${var.your_name}"
    tags={
        ManagedBy="Terraform"
    }
}