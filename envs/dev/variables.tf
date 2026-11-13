variable "environment" {
  description = "Which environment this directory manages."
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be dev or prod."
  }
}

variable "kube_context" {
  description = "The kubeconfig context Terraform uses. Never the current one by accident."
  type        = string
  default     = "kind-tf"
}

variable "cluster_pod_capacity" {
  description = "How many pods the cluster can run: what one kind node allows."
  type        = number
  default     = 110
}
