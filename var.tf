variable "index" {
  description = "Type of instance to create"
  type        = list(string)
  default     = ["t2.micro", "t2.small"]
  
}

variable "abc" {
    type        = number
  description = "Please enter the value 0 for t2.micro and 1 for t2.small"
}