provider "aws" {
  region     = "us-east-1"
  access_key = "AKIAIOSFODNN7EXAMPLE"  # INVALID: hardcoded credentials
  secret_key = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"  # INVALID: hardcoded
}

resource "aws_security_group" "allow_all" {
  name = "allow_all"

  ingress {
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # INVALID: open to world
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]  # INVALID: unrestricted egress
  }
}

resource "aws_instance" "web" {
  ami           = "ami-12345678"
  instance_type = "t2.micro"
  
  root_block_device {
    encrypted = false  # INVALID: unencrypted storage
  }
  
  metadata_options {
    http_tokens = "optional"  # INVALID: IMDSv1 enabled
  }
  
  associate_public_ip_address = true  # INVALID: public IP
  
  user_data = <<-EOF
    #!/bin/bash
    echo "password123" > /root/.secret  # INVALID: hardcoded secret
  EOF
}

resource "aws_s3_bucket" "data" {
  bucket = "my-public-bucket"
  acl    = "public-read-write"  # INVALID: public bucket
}

resource "aws_rds_instance" "db" {
  publicly_accessible = true  # INVALID: public database
  storage_encrypted   = false  # INVALID: unencrypted
  skip_final_snapshot = true  # INVALID: no backup
}
