resource "aws_iam_role" "lambda_role" {
  name = "lambda_execution_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
  })
}

resource "aws_lambda_function" "data_processor" {

  function_name = "data_processor"

  role = aws_iam_role.lambda_role.arn

  runtime = "python3.9"
  handler = "lambda_function.lambda_handler"

  filename = "lambda.zip"
}

resource "aws_lambda_permission" "api_permission" {

  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.data_processor.function_name
  principal     = "apigateway.amazonaws.com"

}

resource "aws_cloudwatch_log_group" "lambda_logs" {

  name              = "/aws/lambda/data_processor"
  retention_in_days = 14

}

resource "aws_lambda_permission" "s3_permission" {

  statement_id  = "AllowS3Invoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.data_processor.function_name
  principal     = "s3.amazonaws.com"

  source_arn = aws_s3_bucket.raw_data.arn

}