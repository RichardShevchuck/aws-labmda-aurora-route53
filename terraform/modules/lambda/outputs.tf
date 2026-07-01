output "lambda_arn" {
  value = aws_lambda_function.api.arn
}

output "lambda_invoke_arn" {
  value = aws_lambda_function.api.invoke_arn
}

output "lambda_function_name" {
  value = aws_lambda_function.api.function_name
}

output "images_bucket_name" {
  value = aws_s3_bucket.lambda_artifacts.bucket
}
