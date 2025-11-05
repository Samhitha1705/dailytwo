terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

provider "local" {}

variable "files" {
  type    = list(string)
  default = ["file1.txt", "file2.txt", "file3.txt"]
}

resource "local_file" "multi" {
  count    = length(var.files)
  filename = var.files[count.index]
  content  = "This is file number: ${count.index + 1}"
}
