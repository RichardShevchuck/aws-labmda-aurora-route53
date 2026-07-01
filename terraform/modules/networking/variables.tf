variable "cidr_block_vpc" {
  description = "The CIDR block for the VPC"
  type        = string
}


variable "cidr_block_subnets" {
  description = "The CIDR block for the subnets"
  type        = list(string)
}


variable "availability_zones" {
  description = "The availability zones for the subnets"
  type        = list(string)

}
