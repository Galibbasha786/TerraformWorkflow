output "bucket_name"{
    description="the name of the s3 bucket that was created"
    value=aws_s3_bucket.my_bucket.bucket
}
output "bucket_arn"{
    description="the unique amazon of the bucket"
    value=aws_s3_bucket.my_bucket.region
}
output "bucket_region"{
    description="which aws region the bucket is in"
    value=aws_s3_bucket.my_bucket.region
}
output "readme_location"{
    description="where readme file live in s3"
    value="s3://${aws_s3_bucket.my_bucket.bucket}/README.txt"
}
output "config_location"{
    description="where the config file lives in s3"
    value="s3://${aws_s3_bucket.my_bucket.bucket}/config/settings.txt"
}
output "state_file_location"{
    description="where terraform stored its state file"
    value="s3://terraform-state-galib/dev/terraform.tfstate"
}