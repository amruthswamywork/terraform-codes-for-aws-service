resource "aws_instance" "example" {
  ami           = "ami-034a8236c75419857"
  
  instance_type = "t3.micro"
  key_name      = "Mumbai"

  tags = {
    Name = "Terraform-EC2"
  }
}