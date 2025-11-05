resource "local_file" "files" {
  for_each = toset(var.file_names)

  filename = "${path.module}/${each.key}"
  content  = var.file_content
}
