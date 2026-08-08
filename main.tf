terraform {
  backend "s3" {
    bucket  = "terraform-remote-state-demy"
    key     = "terraform.tfstate"
    region  = "us-west-2"
    encrypt = true
    profile = "qa-labs"
  }
}

resource "aws_s3_bucket" "example" {
  bucket = "jenkins-test-bucket-{demy}"
}
