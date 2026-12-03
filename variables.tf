variable "region" {
  type    = string
  default = "us-east-1"
}
variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}
variable "subnets" {
  type = map(string)
  default = {
    public  = "10.0.1.0/24"
    private = "10.0.2.0/24"
    db      = "10.0.3.0/24"
  }
}