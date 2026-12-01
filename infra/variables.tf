variable "report_port" {
  description = "Host port for nginx report container"
  type        = number
  default     = 8800
}
variable "student_id_last4" {
  description = "Last four digits of ID"
  type        = string
}
