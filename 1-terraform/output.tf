output "server-public-ip" {
  value = "http://${aws_instance.server.public_ip}"
}