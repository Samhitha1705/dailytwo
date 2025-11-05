terraform {
  required_version = ">= 1.5.0"
}

module "create_files" {
  source       = "./modules/file-creator"
  file_names   = var.file_names
  file_content = var.file_content
}
