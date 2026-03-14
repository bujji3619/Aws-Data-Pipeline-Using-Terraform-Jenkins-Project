resource "aws_iam_role" "glue_role" {
  name = "glue_service_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "glue.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_glue_job" "etl_job" {
  name     = "data_pipeline_glue_job"
  role_arn = aws_iam_role.glue_role.arn

  command {
    script_location = "s3://scripts-bucket/etl-script.py"
    python_version  = "3"
  }

  glue_version = "3.0"
}