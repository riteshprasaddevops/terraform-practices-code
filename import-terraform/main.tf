provider "aws" {
  region = "us-west-2"
}


import {
  id = "i-0cb5a317be6f34066"
  to = aws_instance.server
}

resource "aws_instance" "server" {
  ami           = "ami-06c835a3034dd8168"
  instance_type = "t3.micro"
}