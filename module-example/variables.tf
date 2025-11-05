variable "file_names" {
  type        = list(string)
  description = "List of files to create"
}

variable "file_content" {
  type        = string
  description = "Content to write inside each file"
}
