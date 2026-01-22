output "bedrock_endpoint_id" {
  value = aws_vpc_endpoint.bedrock.id
}

output "transcribe_endpoint_id" {
  value = aws_vpc_endpoint.transcribe.id
}

output "privatelink_security_group_id" {
  value = aws_security_group.privatelink.id
}
