# IaC: 3 VMs for an 8GB laptop (VirtualBox)
VMS = [
  { name: "machine-a", ip: "192.168.56.11", mem: 2560, cpu: 2 },
  { name: "machine-b", ip: "192.168.56.12", mem: 1024, cpu: 1 },
  { name: "machine-c", ip: "192.168.56.13", mem: 2048, cpu: 2 },
]

Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/jammy64"
  config.vm.box_check_update = false
  VMS.each do |vm|
    config.vm.define vm[:name] do |m|
      m.vm.hostname = vm[:name]
      m.vm.network "private_network", ip: vm[:ip]
      m.vm.provider "virtualbox" do |vb|
        vb.name   = vm[:name]
        vb.memory = vm[:mem]
        vb.cpus   = vm[:cpu]
      end
      m.vm.provision "shell", inline: <<-SHELL
        sed -i 's/^#*PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config
        for f in /etc/ssh/sshd_config.d/*.conf; do [ -f "$f" ] && sed -i 's/^#*PasswordAuthentication.*/PasswordAuthentication yes/' "$f"; done
        systemctl restart ssh
      SHELL
      if vm[:name] == "machine-a"
        m.vm.provision "shell", path: "scripts/setup-controller.sh", privileged: false
      end
    end
  end
end
