Internet -> Internet Gateway -> VPC (cc-a02-vpc) -> Public Subnet (1 AZ)
-> Nginx Proxy (cc-a02-nginx-proxy, 13.213.13.41)
-> Backends: web-1 (10.0.10.249), web-2 (10.0.10.154), web-3 (10.0.10.179)
- AWS account (ap-southeast-1), Terraform, SSH key/cert.
cd ~/CC/Assignments/Assignment02/project
terraform init
terraform plan -out=tfplan
terraform apply tfplan- Root main.tf creates VPC (cc-a02-vpc) and passes vpc_id & default_route_table_id to the networking module.
- Public subnet routes 0.0.0.0/0 traffic through the Internet Gateway (IGW).
- Inputs: variables.tf / terraform.tfvars | Outputs: outputs.tf
- Nginx SG (sg-01c862262355108cd): TCP 22, 80, 443 restricted to operator IP/32.

## Tests, Logs & Troubleshooting
- 6.1 Error pages: 404 verified; 502 test showed 200 OK (web-3 active).
- 6.2 Rate limit: 5r/s, burst=3, limit_req_status 429 configured. Live 429 blocked by timeout/IP mismatch.
- 6.3 Health check: scripts/health_check.sh (30s interval). Local log: /tmp/local_health_check.log.
- Remote log (when reachable): /var/log/nginx/backend_health.log.
- Single-AZ limitation: 1 proxy in 1 AZ = single point of failure.
- Troubleshooting: update SG CIDR when dynamic IP changes; reboot if SSH/HTTPS hangs.
