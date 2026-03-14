resource "aws_s3_bucket" "raw_data" {
  bucket = "${var.project_name}-raw-${random_id.rand.hex}"

  tags = {
    Name = "RawDataBucket"
  }
}

resource "aws_s3_bucket" "processed_data" {
  bucket = "${var.project_name}-processed-${random_id.rand.hex}"

  tags = {
    Name = "ProcessedDataBucket"
  }
}

resource "aws_s3_bucket_notification" "bucket_trigger" {

  bucket = aws_s3_bucket.raw_data.id

  lambda_function {
    lambda_function_arn = aws_lambda_function.data_processor.arn
    events              = ["s3:ObjectCreated:*"]
  }

 depends_on = [ 
    aws_lambda_permission.s3_permission
  ]

}
