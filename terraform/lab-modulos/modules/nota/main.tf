resource "local_file" "this" {
  filename = "${path.root}/saida/${var.ambiente}.txt"
  content  = "${var.texto}\n"
}
