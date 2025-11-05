terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

provider "local" {}

variable "file_map" {
  type = map(string)
  default = {
    "info.txt"  = "Hello Info"
    "data.txt"  = "Some data"
    "logs.txt"  = "Log file"
  }
}

resource "local_file" "files" {
  for_each = var.file_map
  filename = each.key
  content  = each.value
}
