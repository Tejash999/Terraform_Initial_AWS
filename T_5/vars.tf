variable "region" {
  default = "us-east-1"
}

variable "zone1" {
  default = "us-east-1a"
}

variable "webuser" {
  default = "ubuntu"
}

variable "amiID" {
  type = map(any)
  default = {
    us-east-1 = "ami-0864a011ed449f3f0"
    us-east-2 = "ami-03a112ae6a20795ec"
  }

}
