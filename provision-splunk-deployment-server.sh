#!/bin/bash

# Update system
apt install net-tools -y

apt install -y wget

# Download Splunk
wget -O /tmp/splunk.tgz "https://download.splunk.com/products/splunk/releases/9.1.2/linux/splunk-9.1.2-b6b9c8185839-Linux-x86_64.tgz"

# Extract
tar -xzvf /tmp/splunk.tgz -C /opt

# Create splunk user
useradd -r -d /opt/splunk splunk
chown -R splunk:splunk /opt/splunk

# Configure user
cat > /opt/splunk/etc/system/local/user-seed.conf << EOL
[user_info]
USERNAME = admin
PASSWORD = Admin2020@
EOL

# Configure ports
cat > /opt/splunk/etc/system/local/web.conf << EOL
[settings]
httpport = 8000
mgmtHostPort = 0.0.0.0:8089
EOL

# Configure as Deployment Server
cat > /opt/splunk/etc/system/local/server.conf << EOL
[general]
serverName = deployment-server
pass4SymmKey = changeme

[license]
active_group = Free
EOL

# Configure deployment server ports
cat > /opt/splunk/etc/system/local/inputs.conf << EOL
[tcp://8080]
disabled = 0

[tcp://8081]
disabled = 0

[default]
host = $(hostname)
EOL

# Set as deployment server
sudo -u splunk /opt/splunk/bin/splunk set deploy-poll 127.0.0.1:8089 -auth admin:Admin2020@

# Start
sudo -u splunk /opt/splunk/bin/splunk start --accept-license --answer-yes --no-prompt

echo "Deployment Server installed on $(hostname)"
echo "IP: $(hostname -I | awk '{print $2}')"
echo "Web: 8000, Management: 8089"
echo "TCP: 8080, 8081"