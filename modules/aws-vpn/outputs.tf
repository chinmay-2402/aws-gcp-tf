output "tunnel1_ip" {
  value = aws_vpn_connection.vpn_1.tunnel1_address
}

output "tunnel2_ip" {
  value = aws_vpn_connection.vpn_2.tunnel1_address
}
output "shared_secret_1" {
  value     = aws_vpn_connection.vpn_1.tunnel1_preshared_key
  sensitive = true
}

output "shared_secret_2" {
  value     = aws_vpn_connection.vpn_2.tunnel1_preshared_key
  sensitive = true
}
