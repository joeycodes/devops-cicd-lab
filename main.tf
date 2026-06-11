terraform {
  required_providers {
    null = { source = "hashicorp/null" }
  }
}

resource "null_resource" "hello" {
  triggers = {
    message = "deploy version 2" 
  }
  provisioner "local-exec" {
    command = "echo 'Applied! message = ${self.triggers.message}'"
  }
}