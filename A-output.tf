output "lb_dns_name" {
  value       = "http://${aws_lb.lb_tf.dns_name}"
  description = "The DNS name of the Load Balancer."
}

output "fqdn" {
  value       = {
    http = "http://${local.domain_name}"
    https = "https://${local.domain_name}"

  }
  description = "The fully qualified domain name for Route 53."
}