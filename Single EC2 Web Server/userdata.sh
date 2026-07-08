#!/bin/bsh
sudo apt update && sudo apt upgrade
sudo apt install -y nginx
sudo systemctl start nginx
sudo systemctl enable nginx
sudo systemctl status nginx

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>Terraform Web Server</title>
</head>
<body>
    <h1>🚀 Hello from Terraform!</h1>
    <p>This EC2 instance was bootstrapped using <strong>user_data</strong>.</p>
</body>
</html>
EOF
