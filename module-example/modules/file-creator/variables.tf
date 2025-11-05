variable "file_names" {
  type        = list(string)
  description = "List of files that will be created"
}

variable "file_content" {
  type        = string
  description = "Content of the files"
}
