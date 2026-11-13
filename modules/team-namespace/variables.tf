variable "team" {
  description = "Team name without the team- prefix, for example checkout."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,20}$", var.team))
    error_message = "team must be lower case letters, digits and dashes, 2 to 21 characters, starting with a letter."
  }
}

variable "environment" {
  description = "dev or prod."
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be dev or prod."
  }
}

variable "quota" {
  description = "What the team may use in this namespace."
  type = object({
    pods   = optional(number, 10)
    cpu    = optional(string, "2")
    memory = optional(string, "2Gi")
  })
  default = {}

  validation {
    condition     = var.quota.pods >= 1 && var.quota.pods <= 50
    error_message = "quota.pods must be between 1 and 50."
  }
}

variable "name_override" {
  description = "Only for namespaces that existed before this module. Leave unset for new teams."
  type        = string
  default     = null
}

variable "extra_viewers" {
  description = "More groups with read access to this namespace, keyed by a short name, for example { audit = \"team-finance-audit\" }."
  type        = map(string)
  default     = {}
}
