#!/bin/bash

sudo dnf update -y

sudo dnf install -y httpd

sudo mkdir -p /var/www/html

sudo chown -R ec2-user:ec2-user /var/www/html
sudo chmod 755 /var/www
sudo chmod 755 /var/www/html

sudo cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>AWS EC2 Website</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            padding-top: 100px;
            background: #f4f4f4;
        }

        .box {
            background: white;
            width: 500px;
            margin: auto;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.2);
        }

        h1 {
            color: #232f3e;
        }

        p {
            color: #555;
            font-size: 20px;
        }
    </style>
</head>

<body>

<div class="box">

    <h1>Welcome to AWS EC2 🚀</h1>

    <p>Apache Web Server is running successfully.</p>

    <p>This website was created using EC2 User Data.</p>

</div>

</body>
</html>
EOF

sudo chown ec2-user:ec2-user /var/www/html/index.html

sudo chmod 644 /var/www/html/index.html

sudo systemctl enable httpd

sudo systemctl start httpd

sudo systemctl restart httpd

sudo echo "User Data executed successfully" > /tmp/userdata-success.txt
