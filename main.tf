resource "aws_instance" "nginx_web_server" {
  ami                    = "ami-0389f259f4c545f2e"
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public_subnet_tf.id
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  key_name               = aws_key_pair.deployer.key_name

  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    delete_on_termination = true
  }

  user_data = <<-EOF
              #!/bin/bash
              set -e
              apt-get update -y
              DEBIAN_FRONTEND=noninteractive apt-get install -y nginx
              systemctl start nginx
              systemctl enable nginx
              EOF

  tags = {
    Name = "tf-ec2-nginx-demo"
  }
}