variable "owner" {
  description = "Owner of the VPC"
  type = string
  default = "my-name"
}

variable "region" {
  description = "AWS Region"
  type = string
  default = "us-east-1"
}

variable "environment" {
  description = "Environment of the VPC"
  type = string
  default = "dev"
}

variable "vpc_enable_dns_support" {
  description = "Enable DNS Support for the VPC"
  type = bool
  default = true
}

variable "vpc_enable_dns_hostnames" {
  description = "Enable DNS Hostnames for the VPC"
  type = bool
  default = true
}

# VPC Name
variable "vpc_name" {
  description = "VPC Name"
  type = string 
  default = "my-vpc-dev"
}

# VPC CIDR Block
variable "cidr_block" {
  description = "VPC CIDR Block"
  type = string 
  default = "10.0.0.0/16"
}

# VPC Availability Zones
variable "availability_zones" {
  description = "Availability Zones"
  type = list(string)
  default = ["us-east-1a", "us-east-1b"]
}

# VPC Public Subnets
variable "public_subnets" {
  description = "Public Subnets"
  type = list(string)
  default = ["10.0.101.0/24", "10.0.102.0/24"]
}

# VPC Private Subnets
variable "private_subnets" {
  description = "Private Subnets"
  type = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

# VPC Database Subnets
variable "database_subnets" {
  description = "Database Subnets"
  type = list(string)
  default = ["10.0.151.0/24", "10.0.152.0/24"]
}

# VPC Create Database Subnet Group (True / False)
variable "vpc_create_database_subnet_group" {
  description = "VPC Create Database Subnet Group"
  type = bool
  default = true 
}

# VPC Create Database Subnet Route Table (True or False)
variable "vpc_create_database_subnet_route_table" {
  description = "VPC Create Database Subnet Route Table"
  type = bool
  default = true   
}

  
# VPC Enable NAT Gateway (True or False) 
variable "vpc_enable_nat_gateway" {
  description = "Enable NAT Gateways for Private Subnets Outbound Communication"
  type = bool
  default = true  
}

# VPC Single NAT Gateway (True or False)
variable "vpc_single_nat_gateway" {
  description = "Enable only single NAT Gateway in one Availability Zone to save costs during"
  type = bool
  default = true
}