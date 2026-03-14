output "raw_bucket" {
  value = aws_s3_bucket.raw_data.bucket
}

output "processed_bucket" {
  value = aws_s3_bucket.processed_data.bucket
}

output "api_id" {
  value = aws_api_gateway_rest_api.data_api.id
}