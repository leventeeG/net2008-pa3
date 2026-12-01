output "report_url" {
  description = "URL of report web server"
  value       = "http://localhost:${var.report_port}"
}

output "student_id_last4" {
  description = "Last four digits of ID"
  value       = var.student_id_last4
}
