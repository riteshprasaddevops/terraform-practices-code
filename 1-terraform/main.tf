resource "aws_instance" "server" {
  ami             = local.instance_ami
  instance_type   = local.instance_type
  key_name        = var.key-name
  security_groups = var.my-terraform-sg
  tags = {
    Name = "${local.first_name}-${local.second_name}-${local.third_name}"
  }
  user_data = <<-EOF
    #!/bin/bash

    # Variabless
    package="nginx wget unzip"
    url="https://www.tooplate.com/zip-templates/2156_graphite_creative.zip"
    art_name="2156_graphite_creative"
    svc="nginx"

    echo "############################################"
    echo "Updating OS"
    apt update -y

    echo "############################################"
    echo "Installing packages"
    apt install $package -y

    echo "############################################"
    echo "Downloading website"
    wget -O $art_name.zip $url

    echo "############################################"
    echo "Extracting ZIP file"
    unzip -o $art_name.zip

    echo "############################################"
    echo "Deploying website"
    rm -rf /var/www/html/*
    cp -r $art_name/* /var/www/html/

    echo "############################################"
    echo "Starting Nginx"
    systemctl enable $svc
    systemctl restart $svc

    echo "Website deployment completed"
  EOF
}

