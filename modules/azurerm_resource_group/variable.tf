variable "rg_name" {
 description = "This rg is created for todoapp"
 type = map(object({ 
    name = string
    location = string
    managed_by = optional (string)
    tags = optional (map(string))
}))
}

