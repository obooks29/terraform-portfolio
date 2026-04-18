output "cloudfront_url" {
  description = "Live URL of the portfolio site"
  value       = "https://${aws_cloudfront_distribution.portfolio.domain_name}"
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID (needed for cache invalidation)"
  value       = aws_cloudfront_distribution.portfolio.id
}

output "s3_bucket_name" {
  description = "S3 bucket name"
  value       = aws_s3_bucket.portfolio.id
}

output "api_gateway_url" {
  description = "Contact form API endpoint"
  value       = "${aws_apigatewayv2_api.contact.api_endpoint}/contact"
}

output "lambda_function_name" {
  description = "Lambda function name"
  value       = aws_lambda_function.contact_form.function_name
}
