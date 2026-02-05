# -*- mode: ruby -*-
# vi: set ft=ruby :

# All Vagrant configuration is done below. The "2" in Vagrant.configure
# configures the configuration version (we support older styles for
# backwards compatibility). Please don't change it unless you know what
# you're doing.
Vagrant.configure("2") do |config|
  # The most common configuration options are documented and commented below.
  # For a complete reference, please see the online documentation at
  # https://docs.vagrantup.com.

  # Every Vagrant development environment requires a box. You can search for
  # boxes at https://vagrantcloud.com/search.
  config.vm.box = "bento/ubuntu-22.04" 
  
  config.vm.provider "vmware_desktop" do |v|
    v.gui = false
    v.linked_clone = true
    v.vmx["memsize"] = "2048"
    v.vmx["numvcpus"] = "2"
  end
  
  config.vm.provision :docker
  
  #config.vm.network :private_network, type: "dhcp", vnet: "Hacknet"
  
  # Master static IP
  master_ip = "192.168.60.141"
  
  config.vm.define "master" do |subconfig|
    subconfig.vm.hostname = "master"
    subconfig.vm.network :private_network, ip: master_ip
  end
  
  number_of_workers = 2
  base_ip = master_ip.split('.')
  base_ip_prefix = base_ip[0..2].join('.')  # "192.168.60"
  master_last_octet = base_ip[3].to_i  

  (1..number_of_workers).each do |i|
	worker_ip = "#{base_ip_prefix}.#{master_last_octet + i*10}"
    config.vm.define "worker#{i}" do |subconfig|
      subconfig.vm.hostname = "worker#{i}"
      subconfig.vm.network :private_network, ip: worker_ip
    end
  end

  # Disable automatic box update checking. If you disable this, then
  # boxes will only be checked for updates when the user runs
  # `vagrant box outdated`. This is not recommended.
  # config.vm.box_check_update = false

  # Create a forwarded port mapping which allows access to a specific port
  # within the machine from a port on the host machine. In the example below,
  # accessing "localhost:8080" will access port 80 on the guest machine.
  # NOTE: This will enable public access to the opened port
  # config.vm.network "forwarded_port", guest: 80, host: 8080

  # Create a forwarded port mapping which allows access to a specific port
  # within the machine from a port on the host machine and only allow access
  # via 127.0.0.1 to disable public access
  # config.vm.network "forwarded_port", guest: 80, host: 8080, host_ip: "127.0.0.1"

  # Create a private network, which allows host-only access to the machine
  # using a specific IP.
  # config.vm.network "private_network", ip: "192.168.33.10"

  # Create a public network, which generally matched to bridged network.
  # Bridged networks make the machine appear as another physical device on
  # your network.
  # config.vm.network "public_network"

  # Share an additional folder to the guest VM. The first argument is
  # the path on the host to the actual folder. The second argument is
  # the path on the guest to mount the folder. And the optional third
  # argument is a set of non-required options.
  # config.vm.synced_folder "../data", "/vagrant_data"

  # Provider-specific configuration so you can fine-tune various
  # backing providers for Vagrant. These expose provider-specific options.
  # Example for VirtualBox:
  #
  # config.vm.provider "virtualbox" do |vb|
  #   # Display the VirtualBox GUI when booting the machine
  #   vb.gui = true
  #
  #   # Customize the amount of memory on the VM:
  #   vb.memory = "1024"
  # end
  #
  # View the documentation for the provider you are using for more
  # information on available options.

  # Enable provisioning with a shell script. Additional provisioners such as
  # Ansible, Chef, Docker, Puppet and Salt are also available. Please see the
  # documentation for more information about their specific syntax and use.
  # config.vm.provision "shell", inline: <<-SHELL
  #   apt-get update
  #   apt-get install -y apache2
  # SHELL
    config.vm.provision "shell", inline: <<-SHELL
      #sudo ex +"%s@DPkg@//DPkg" -cwq /etc/apt/apt.conf.d/70debconf
      #sudo dpkg-reconfigure debconf -f noninteractive -p critical
      #https://serverfault.com/questions/500764/dpkg-reconfigure-unable-to-re-open-stdin-no-file-or-directory
      export DEBIAN_FRONTEND=noninteractive
      apt-get update
      apt-get install -y avahi-daemon libnss-mdns
    SHELL
	
	#config.vm.provision "shell", path: "k8s-setup.sh"

  config.vm.provision "shell" do |s|
    s.path = "k8s-setup.sh"
    # Sets environment variables for the shell script execution
    s.env = { "DEBIAN_FRONTEND" => "noninteractive" }
  end
end
