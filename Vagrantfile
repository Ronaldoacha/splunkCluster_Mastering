Vagrant.configure("2") do |config|
  config.vm.boot_timeout = 190
  
  # Universal Forwarder 1
  config.vm.define "uf1" do |uf1|
    uf1.vm.box = "ubuntu/jammy64"
    uf1.vm.hostname = "splunk-uf1"
    uf1.vm.network "private_network", ip: "192.168.56.101"
    uf1.vm.network "forwarded_port", guest: 8000, host: 8001, auto_correct: true
    uf1.vm.network "forwarded_port", guest: 8089, host: 8089, auto_correct: true
    uf1.vm.network "forwarded_port", guest: 9997, host: 9997, auto_correct: true
    
    uf1.vm.provider "virtualbox" do |vb|
      vb.memory = "1024"
      vb.cpus = 1
      vb.name = "splunk-uf1"
    end
    
    uf1.vm.provision "shell", path: "provision-splunk-universal-forwarder.sh"
  end

  # Universal Forwarder 2
  config.vm.define "uf2" do |uf2|
    uf2.vm.box = "ubuntu/jammy64"
    uf2.vm.hostname = "splunk-uf2"
    uf2.vm.network "private_network", ip: "192.168.56.102"
    uf2.vm.network "forwarded_port", guest: 8000, host: 8002, auto_correct: true
    uf2.vm.network "forwarded_port", guest: 8089, host: 8090, auto_correct: true
    uf2.vm.network "forwarded_port", guest: 9997, host: 9998, auto_correct: true
    
    uf2.vm.provider "virtualbox" do |vb|
      vb.memory = "1024"
      vb.cpus = 1
      vb.name = "splunk-uf2"
    end
    
    uf2.vm.provision "shell", path: "provision-splunk-universal-forwarder.sh"
  end

  # Indexer This is where data gets stored and indexed
  config.vm.define "idx1" do |idx1|
    idx1.vm.box = "ubuntu/jammy64"
    idx1.vm.hostname = "splunk-idx1"
    idx1.vm.network "private_network", ip: "192.168.56.103"
    idx1.vm.network "forwarded_port", guest: 8000, host: 8003, auto_correct: true
    idx1.vm.network "forwarded_port", guest: 8089, host: 8091, auto_correct: true
    idx1.vm.network "forwarded_port", guest: 9997, host: 9999, auto_correct: true
    
    idx1.vm.provider "virtualbox" do |vb|
      vb.memory = "4096"  # Indexers need more memory for indexing
      vb.cpus = 2
      vb.name = "splunk-idx1"
    end
    
    idx1.vm.provision "shell", path: "provision-splunk-indexer.sh"
  end

  # Heavy Forwarder
  config.vm.define "hf" do |hf|
    hf.vm.box = "ubuntu/jammy64"
    hf.vm.hostname = "splunk-hf"
    hf.vm.network "private_network", ip: "192.168.56.104"
    hf.vm.network "forwarded_port", guest: 8000, host: 8004, auto_correct: true
    hf.vm.network "forwarded_port", guest: 8089, host: 8092, auto_correct: true
    hf.vm.network "forwarded_port", guest: 9997, host: 10000, auto_correct: true
    hf.vm.network "forwarded_port", guest: 8080, host: 8080, auto_correct: true
    hf.vm.network "forwarded_port", guest: 8081, host: 8081, auto_correct: true
    
    hf.vm.provider "virtualbox" do |vb|
      vb.memory = "2048"
      vb.cpus = 2
      vb.name = "splunk-hf"
    end
    
    hf.vm.provision "shell", path: "provision-splunk-heavy-forwarder.sh"
  end

  # Search Head
  config.vm.define "sh" do |sh|
    sh.vm.box = "ubuntu/jammy64"
    sh.vm.hostname = "splunk-sh"
    sh.vm.network "private_network", ip: "192.168.56.105"
    sh.vm.network "forwarded_port", guest: 8000, host: 8005, auto_correct: true
    sh.vm.network "forwarded_port", guest: 8089, host: 8093, auto_correct: true
    sh.vm.network "forwarded_port", guest: 8080, host: 8082, auto_correct: true
    sh.vm.network "forwarded_port", guest: 8081, host: 8083, auto_correct: true
    
    sh.vm.provider "virtualbox" do |vb|
      vb.memory = "4096"
      vb.cpus = 2
      vb.name = "splunk-sh"
    end
    
    sh.vm.provision "shell", path: "provision-splunk-search-head.sh"
  end

  # Deployment Server
  config.vm.define "ds" do |ds|
    ds.vm.box = "ubuntu/jammy64"
    ds.vm.hostname = "splunk-ds"
    ds.vm.network "private_network", ip: "192.168.56.106"
    ds.vm.network "forwarded_port", guest: 8000, host: 8006, auto_correct: true
    ds.vm.network "forwarded_port", guest: 8089, host: 8094, auto_correct: true
    ds.vm.network "forwarded_port", guest: 8080, host: 8084, auto_correct: true
    ds.vm.network "forwarded_port", guest: 8081, host: 8085, auto_correct: true
    
    ds.vm.provider "virtualbox" do |vb|
      vb.memory = "4096"
      vb.cpus = 2
      vb.name = "splunk-ds"
    end
    
    ds.vm.provision "shell", path: "provision-splunk-deployment-server.sh"
  end
end