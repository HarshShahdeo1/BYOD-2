# outputs.tf

output "web_server_url" {
  description = "Public URL of the web server"
  value       = "http://${aws_instance.web.public_ip}"
}