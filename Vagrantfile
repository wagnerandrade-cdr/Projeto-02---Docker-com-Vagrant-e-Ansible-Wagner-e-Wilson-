# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|
  # Box Debian Bookworm
  config.vm.box = "debian/bookworm64"

  # Desabilita geração de chaves SSH
  config.ssh.insert_key = false

  # Hostname: nome1.nome2
  config.vm.hostname = "wagner.wilson"

  # Rede privada
  config.vm.network "private_network", ip: "192.168.56.104"

  # Configuração da VM (VirtualBox)
  config.vm.provider "virtualbox" do |vb|
    vb.memory = 1024
    vb.name   = "wagner-wilson-projeto02"
  end

  # Desabilita verificação de Guest Additions
  if Vagrant.has_plugin?("vagrant-vbguest")
    config.vbguest.auto_update = false
  end
  config.vm.provider "virtualbox" do |vb|
    vb.customize ["modifyvm", :id, "--audio", "none"]
  end

  # Provisionamento via Ansible
  config.vm.provision "ansible" do |ansible|
    ansible.playbook = "playbook_ansible.yml"
    ansible.verbose  = "v"
  end
end
