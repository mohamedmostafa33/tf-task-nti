variable "group_name" {
  description = "The name of the IAM group"
  type        = string
  default     = "developers"
}

variable "users" {
  description = "The list of IAM users to be added to the group"
  type        = list(string)
}