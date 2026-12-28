output "vpc_id" {
  value = aws_vpc.myapp_vpc.id
}

output "subnet_id" {
  value = module.networking.subnet_id
}

output "igw_id" {
  value = module.networking.igw_id
}

output "route_table_id" {
  value = module.networking.route_table_id
}

output "nginx_public_ip" {
  value = module.nginx_server.public_ip
}

output "nginx_instance_id" {
  value = module.nginx_server.instance_id
}

output "backend_servers_info" {
  value = {
    for k, v in module.backend_servers : k => {
      instance_id = v.instance_id
      private_ip  = v.private_ip
      public_ip   = v.public_ip
    }
  }
}
