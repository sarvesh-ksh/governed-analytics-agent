variable "aws_account_id" {
  type = string
}

variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "snowflake_account" {
  type = string
}

variable "project" {
  type    = string
  default = "gaa"
}

variable "snowflake_iam_user_arn" {
  type = string
}

variable "snowflake_external_id" {
  type = string
}
