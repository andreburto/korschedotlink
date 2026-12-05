variable "domain_url" {
  type    = string
}

variable "zone_id" {
  type    = string
}

# Origins allowed to make cross-origin requests to the CloudFront distribution.
variable "cors_allowed_origins" {
  type    = list(string)
  default = ["*"]
}

# HTTP methods allowed for cross-origin requests.
variable "cors_allowed_methods" {
  type    = list(string)
  default = ["GET", "HEAD", "OPTIONS"]
}

# Request headers allowed for cross-origin requests.
variable "cors_allowed_headers" {
  type    = list(string)
  default = ["*"]
}

# How long (in seconds) browsers may cache a CORS preflight response.
variable "cors_max_age_seconds" {
  type    = number
  default = 600
}

variable "aws_region" {
  type    = string
  default = "us-east-1"
}
