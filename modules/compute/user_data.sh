#!/bin/bash
set -e

# Update package lists
apt-get update -y

# Install Nginx
apt-get install -y nginx

# Start and enable Nginx
systemctl enable --now nginx

# Create custom landing page
cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AWS Infrastructure Automation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #0f172a;
            color: #ffffff;
            text-align: center;
            padding: 80px 20px;
        }
        h1 {
            color: #38bdf8;
        }
        .status {
            color: #4ade80;
            font-size: 24px;
        }
        .container {
            max-width: 800px;
            margin: auto;
            padding: 40px;
            background-color: #1e293b;
            border-radius: 12px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>AWS Infrastructure Automation</h1>
        <h2>Using Terraform & GitHub Actions</h2>
        <p class="status">Deployment Successful!</p>
        <p>Infrastructure provisioned using Terraform.</p>
        <p>Web server configured automatically using EC2 User Data.</p>
        <hr>
        <p>Project 03 | DevOps</p>
        <p>Developed by Prem Vishal</p>
    </div>
</body>
</html>
EOF