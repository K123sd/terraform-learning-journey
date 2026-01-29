output "final_public_ip" {
  description = "The IP address coming from the module"
  value       = module.my_webserver_module.public_ip
}

