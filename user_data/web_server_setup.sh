#!/bin/bash
set -xe

yum update -y
yum install -y httpd

systemctl enable httpd
systemctl start httpd

TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" -s \
  http://169.254.169.254/latest/meta-data/instance-id)

HOSTNAME=$(hostname)

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>TechCorp Web Server</title>
</head>
<body>
  <h1>TechCorp Web Application</h1>
  <p>This page is served from:</p>
  <ul>
    <li><strong>Instance ID:</strong> $INSTANCE_ID</li>
    <li><strong>Hostname:</strong> $HOSTNAME</li>
  </ul>
</body>
</html>
EOF
