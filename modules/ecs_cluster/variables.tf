variable "service_namespace" {
  description = "Service Connect namespace"
  type        = string
}

variable "tags" {
  description = "Tags for resources"
  type        = map(string)
}