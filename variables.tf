variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "S3 bucket name for the portfolio site"
  type        = string
  default     = "bukolajimoh-portfolio"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "production"
}

variable "contact_email" {
  description = "Email address for contact form submissions"
  type        = string
  default     = "bukolaayodelejimoh@gmail.com"
}
