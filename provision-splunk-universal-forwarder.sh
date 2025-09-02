#!/bin/bash

# Update system
apt install net-tools -y

apt install -y wget

# Download Universal Forwarder
wget -O /tmp/splunkforwarder.tgz "https://download.splunk.com/products/universalforwarder/releases/9.1.2/linux/splunkforwarder-9.1.2-b6b9c8185839-Linux-x86_64.tgz"

# Extract
tar -xzvf /tmp/splunkforwarder.tgz -C /opt

# Create splunk user
useradd -r -d /opt/splunkforwarder splunk
chown -R splunk:splunk /opt/splunkforwarder

# Configure user
cat > /opt/splunkforwarder/etc/system/local/user-seed.conf << EOL
[tcpout]
defaultGroup = idx1_group,ds_fallback

[tcpout:idx1_group]
server = 192.168.56.103:9997

[tcpout:ds_fallback]
server = 192.168.56.106:9997
[user_info]
USERNAME = admin
PASSWORD = Admin2020@
EOL

# Configure ports for Universal Forwarder
cat > /opt/splunkforwarder/etc/system/local/web.conf << EOL
[settings]
httpport = 8000
mgmtHostPort = 127.0.0.1:8089
EOL

# Configure receiving on 9997
cat > /opt/splunkforwarder/etc/system/local/inputs.conf << EOL
[splunktcp://9997]
disabled = 0

[default]
host = $(hostname)
EOL

# Start Universal Forwarder
sudo -u splunk /opt/splunkforwarder/bin/splunk start --accept-license --answer-yes --no-prompt
sudo -u splunk /opt/splunkforwarder/bin/splunk enable listen 9997 -auth admin:Admin2020@

echo "Universal Forwarder installed on $(hostname)"
echo "IP: $(hostname -I | awk '{print $2}')"
echo "Web Port: 8000"
echo "Management Port: 8089"
echo "Receiving Port: 9997"