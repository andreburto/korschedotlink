# Adds CORS headers to every response served by the distribution.
resource "aws_cloudfront_response_headers_policy" "korsche_cors" {
  name    = "korsche-cors"
  comment = "CORS headers for the Korsche distribution"

  cors_config {
    access_control_allow_credentials = false
    origin_override                  = true

    access_control_allow_headers {
      items = var.cors_allowed_headers
    }

    access_control_allow_methods {
      items = var.cors_allowed_methods
    }

    access_control_allow_origins {
      items = var.cors_allowed_origins
    }

    access_control_max_age_sec = var.cors_max_age_seconds
  }
}

resource "aws_cloudfront_distribution" "korsche" {
  origin {
    domain_name              = aws_s3_bucket.korsche.bucket_domain_name
    origin_id                = aws_s3_bucket.korsche.id
  }

  enabled             = true
  is_ipv6_enabled     = false
  comment             = "Some comment"
  default_root_object = "index.html"

  aliases = [var.domain_url]

  logging_config {
    include_cookies = false
    bucket          = aws_s3_bucket.korsche_logs.bucket_regional_domain_name
  }

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = aws_s3_bucket.korsche.id
    viewer_protocol_policy = "redirect-to-https"
    response_headers_policy_id = aws_cloudfront_response_headers_policy.korsche_cors.id

    forwarded_values {
      query_string = false

      cookies {
        forward = "all"
      }
    }
  }

  price_class = "PriceClass_100"

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = false
    acm_certificate_arn            = aws_acm_certificate.korsche.arn
    ssl_support_method             = "sni-only"
    minimum_protocol_version       = "TLSv1.2_2021"
  }
}