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
