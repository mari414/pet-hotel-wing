variable "owner" {
  type        = string
  description = "mariam"
}

variable "location" {
  type        = string
  description = "Azure region for the wing"
  default     = "westeurope"
}

variable "wing_name" {
  type        = string
  description = "name of the hotel wing"
}

variable "guests" {
  type        = list(string)
  description = "list of pets"
}
