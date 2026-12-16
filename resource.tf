resource "aws_instance" "ec2"{
    ami = "ami-0d8b9c31ac1c908f3"
    instance_type = "t3.micro"
    key_name = "pawan"
    vpc_security_group_ids = ["sg-0ee3fb679eac449de"]
    tags = {
        Name = "my-server"
  }
}

resource "aws_s3_bucket" "s3" {
    bucket = "pawantech.space"
    tags = {
        Name = "pawan.tech.space"
        
    }
}

