terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region  = "eu-north-1"
  profile = "startup-challenge"
}

# Security group
resource "aws_security_group" "web" {
  name        = "week6-web-sg"
  description = "Allow public HTTP traffic"
  vpc_id      = "vpc-096bb503d316ad360"

  ingress {
    description = "HTTP access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "week6-web-sg"
    Project = "Week6"
  }
}

# IAM role for secure Systems Manager access
resource "aws_iam_role" "ec2_ssm" {
  name = "week6-ec2-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ec2_ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "ec2" {
  name = "week6-ec2-profile"
  role = aws_iam_role.ec2_ssm.name
}

# EC2 web server
resource "aws_instance" "web" {
  ami                         = "ami-0a925b514f77b3e1e"
  instance_type               = "t3.micro"
  subnet_id                   = "subnet-05146b0b7e6656fc1"
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.web.id
  ]

  iam_instance_profile = aws_iam_instance_profile.ec2.name

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_size = 8
    volume_type = "gp3"
    encrypted   = true
  }

  user_data = <<-EOF
    #!/bin/bash
    dnf install -y docker
    systemctl enable --now docker
    systemctl enable --now amazon-ssm-agent

    mkdir -p /opt/week6

    cat > /opt/week6/index.html <<'HTML'
    <!DOCTYPE html>
    <html>
    <head><title>Week 6 Cloud Deployment</title></head>
    <body>
      <h1>Week 6 Production Cloud Deployment</h1>
      <p>Application deployed successfully on AWS EC2.</p>
      <p>Containerised with Docker and served by Nginx.</p>
    </body>
    </html>
    HTML

    docker run -d --restart unless-stopped \
      --name week6-app \
      -p 80:80 \
      -v /opt/week6/index.html:/usr/share/nginx/html/index.html:ro \
      nginx:alpine
  EOF

  tags = {
    Name    = "week6-production-web"
    Project = "Week6"
  }
}

output "instance_id" {
  value = aws_instance.web.id
}

output "public_ip" {
  value = aws_instance.web.public_ip
}
