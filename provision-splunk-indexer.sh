#!/bin/bash

# Update system
echo "Updating system packages..."
apt install net-tools -y
# Install dependencies
echo "Installing dependencies..."
apt install -y wget

# Download Splunk
echo "Downloading Splunk..."
wget -O /tmp/splunk.tgz "https://download.splunk.com/products/splunk/releases/9.1.2/linux/splunk-9.1.2-b6b9c8185839-Linux-x86_64.tgz"

# Extract Splunk
echo "Extracting Splunk..."
tar -xzvf /tmp/splunk.tgz -C /opt

# Create splunk user
echo "Creating splunk user..."
useradd -r -d /opt/splunk splunk
chown -R splunk:splunk /opt/splunk

# Configure user
echo "Creating user-seed.conf..."
cat > /opt/splunk/etc/system/local/user-seed.conf << EOL
[splunktcp://9997]
disabled = 0

[tcp://8080]
disabled = 0

[tcp://8081]
disabled = 0

[default]
host = $(hostname)

[tcpout]
defaultGroup = sh_group

[tcpout:sh_group]
server = 192.168.56.105:9997

[user_info]
USERNAME = admin
PASSWORD = Admin2020@
EOL

# Configure as Indexer
echo "Configuring as Indexer..."
cat > /opt/splunk/etc/system/local/server.conf << EOL
[general]
serverName = indexer1
pass4SymmKey = changeme

[license]
active_group = Free

[indexing]
indexThreads = 2
EOL

# Configure receiving port 9997
echo "Configuring receiving port..."
cat > /opt/splunk/etc/system/local/inputs.conf << EOL
[splunktcp://9997]
disabled = 0

[default]
host = $(hostname)
EOL

# Configure web interface
echo "Configuring web interface..."
cat > /opt/splunk/etc/system/local/web.conf << EOL
[settings]
httpport = 8000
mgmtHostPort = 0.0.0.0:8089
EOL

# Start Splunk
echo "Starting Splunk..."
sudo -u splunk /opt/splunk/bin/splunk start --accept-license --answer-yes --no-prompt

# Enable receiving on port 9997
echo "Enabling receiving on port 9997..."
sudo -u splunk /opt/splunk/bin/splunk enable listen 9997 -auth admin:Admin2020@

# Enable boot start
echo "Enabling boot start..."
sudo -u splunk /opt/splunk/bin/splunk enable boot-start -user splunk

echo "=============================================="
echo "Splunk Indexer installation completed!"
echo "IP: $(hostname -I | awk '{print $2}')"
echo "Web Interface: http://localhost:8003"
echo "Receiving Port: 9997 (for forwarders)"
echo "Management Port: 8089"
echo "Username: admin"
echo "Password: Admin2020@"
echo "=============================================="