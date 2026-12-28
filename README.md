az account show
pwd
cat /etc/os-release
whoami
git --version
az account show --output table
puppet --version
facter --version
mkdir -p ~/puppet-capstone/control-repo
cd ~/puppet-capstone/control-repo
pwd
git init
git config --global user.name Rameshpvl
git config --global user.email ramesh.pvl@gmail.com
mkdir -p data/{environments,os,nodes}
mkdir -p manifests
mkdir -p site/profile/manifests/webserver
mkdir -p site/profile/templates
mkdir -p site/profile/lib/facter
mkdir -p site/profile/facts.d
mkdir -p site/role/manifests
touch environment.conf
touch hiera.yaml
touch Puppetfile
touch README.md
touch .gitignore
touch data/common.yaml
touch data/environments/development.yaml
touch data/environments/staging.yaml
touch data/environments/production.yaml
touch data/os/RedHat.yaml
touch data/os/Debian.yaml
touch data/nodes/db01.fincore.internal.yaml
touch manifests/site.pp
touch site/profile/manifests/base.pp
touch site/profile/manifests/webserver.pp
touch site/profile/manifests/database.pp
touch site/profile/manifests/loadbalancer.pp
touch site/profile/manifests/webserver/vhost.pp
touch site/profile/templates/motd.epp
touch site/profile/templates/vhost.conf.epp
touch site/profile/templates/sshd_config.epp
touch site/profile/lib/facter/compliance_status.rb
touch site/profile/facts.d/deployment_info.yaml
touch site/role/manifests/web_server.pp
touch site/role/manifests/db_server.pp
touch site/role/manifests/load_balancer.pp
ls -la
find . -type f | sort
cat > environment.conf <<'EOF'
modulepath = site:modules:$basemodulepath
manifest = manifests
EOF

cat environment.conf
cat > Puppetfile <<'EOF'
forge 'https://forge.puppet.com'

mod 'puppetlabs/stdlib',     '9.4.1'
mod 'puppetlabs/firewall',   '8.1.0'
mod 'puppetlabs/postgresql', '10.4.0'
mod 'puppetlabs/haproxy',    '8.2.0'
mod 'puppetlabs/concat',     '9.0.0'
EOF

git add .
git commit -m "Initial Puppet control repository structure"
git branch -M development
git branch staging
git branch production
git branch
git remote -v
git push -u origin development
git remote add origin https://github.com/Rameshpvl/control-repo.git
git remote -v
git push -u origin development
git push -u origin staging
git push -u origin production
git status
sudo apt update
sudo apt upgrade -y
puppet --version
facter --version
which puppet
tree -a
history
sudo apt update
sudo apt install -y   git curl wget vim tree   build-essential ruby ruby-dev
git --version
ruby --version
gem --version
git status
git config --global user.name Rameshpvl
git config --global user.email ramesh.pvl@gmail.com
git config --global init.defaultBranch development
git config --global core.editor vim
puppet --version
facter --version
which puppet
puppet --version
cd /tmp
wget https://apt.puppet.com/puppet8-release-jammy.deb
sudo dpkg -i puppet8-release-jammy.deb
sudo apt update
sudo apt install -y puppet-agent
cd /tmp
wget https://apt.puppet.com/puppet8-release-jammy.deb
sudo dpkg -i puppet8-release-jammy.deb
sudo apt update
sudo apt install -y puppet-agent
cd ~/puppet-capstone/control-repo
git status
vim hiera.yaml
vim data/common.yaml
vim data/os/Debian.yaml
vim data/os/RedHat.yaml
vim data/environments/development.yaml
vim data/environments/staging.yaml
vim data/environments/production.yaml
vim data/common.yaml
vim site/profile/templates/motd.epp
vim site/profile/manifests/base.pp
vim site/profile/templates/sshd_config.epp
vim site/role/manifests/web_server.pp
vim site/role/manifests/db_server.pp
vim site/role/manifests/load_balancer.pp
vim manifests/site.pp
git add .
git commit -m "Profile and roles configuration"
git branch staging
git branch production
git branch
git push -u origin development
git checkout staging
git merge development
git push -u origin staging
git checkout production
git merge staging
git push -u origin production
git branch
git checkout development
git branch
vim db01.fincore.internal.yaml
git push -u origin development
git commit -m "plain text added"
git add .
git commit -m "plain text added"
git push -u origin development
sudo gem install r10k
whoami
id
sudo -i
sudo su -
su -
ruby --version
gem --version
gem install --user-install r10k --no-document
export PATH="$(ruby -r rubygems -e 'puts Gem.user_dir')/bin:$PATH"
r10k version
echo 'export PATH="$(ruby -r rubygems -e '\''puts Gem.user_dir'\'')/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
sudo apt update
sudo apt upgrade -y
sudo apt install -y   git curl wget vim tree   build-essential ruby ruby-dev
puppet --version
facter --version
which puppet
sudo gem install r10k
sudo mkdir -p /etc/puppetlabs/r10k
cd /etc/puppetlabs/r10k
sudo /opt/puppetlabs/puppet/bin/gem install hiera-eyaml
sudo mkdir -p /etc/puppetlabs/puppet/keys
cd /etc/puppetlabs/puppet/keys
sudo /opt/puppetlabs/puppet/bin/eyaml createkeys
facter -p compliance_status
sudo puppet agent -t
puppet agent -t
cd ~/puppet-capstone/control-repo
find manifests site -name '*.pp'   -exec puppet parser validate {} \;
find site -name '*.epp'   -exec puppet epp validate {} \;
sudo gem install puppet-lint
sudo puppet lookup profile::base::ntp_servers   --environment development   --node web01.fincore.internal   --explain
git status
git branch
tree -a -I '.git'
puppet --version
facter --version
ruby --version
gem --version
gem install --user-install puppet-lint --no-document
export PATH="$(ruby -r rubygems -e 'puts Gem.user_dir')/bin:$PATH"
puppet-lint --version
find . -name "*.pp" -type f -exec puppet-lint {} \;
find . -name "*.pp" -type f -exec puppet parser validate {} \;
gem install --user-install r10k --no-document
export PATH="$(ruby -r rubygems -e 'puts Gem.user_dir')/bin:$PATH"
r10k version
az vm list -d   --query "[].{VMName:name,ResourceGroup:resourceGroup,PowerState:powerState,PublicIP:publicIps,PrivateIP:privateIps}"   --output table
az vm show   --resource-group puppet-capstone-rg   --name puppet-primary   --show-details   --query publicIps   --output tsv
az account show   --query "{Name:name,State:state,SubscriptionId:id}"   --output table
az account list   --query "[].{Name:name,State:state,SubscriptionId:id}"   --output table
az account set --subscription "YOUR_SUBSCRIPTION_NAME"
az account set --subscription PRODUCTION_Central_1793196588533
az group list   --query "[].{Name:name,Location:location}"   --output table
az logout
az login --scope "https://management.core.windows.net//.default"
az group create   --name puppet-capstone-rg   --location centralindia
az group exists --name puppet-capstone-rg
az account show   --query "{Name:name,State:state,SubscriptionId:id}"   --output table
az account list   --query "[].{Name:name,State:state,SubscriptionId:id}"   --output table
az account set --subscription PRODUCTION_Central_179319658853
az account show   --query "{Subscription:name,SubscriptionId:id,State:state,DefaultRegion:environmentName}"   --output table
az group show   --name puppet-capstone-rg   --query "{Name:name,Location:location,State:properties.provisioningState}"   --output table
az vm list -d   --resource-group puppet-capstone-rg   --query "[].{VMName:name,PowerState:powerState,PrivateIP:privateIps,PublicIP:publicIps}"   --output table
az network vnet list   --resource-group puppet-capstone-rg   --query "[].{Name:name,AddressSpace:addressSpace.addressPrefixes,Location:location}"   --output table
az vm list-skus   --location centralindia   --size Standard_D4s_v5   --query "[].{Size:name,Restrictions:restrictions}"   --output json
az vm list-skus   --location centralindia   --size Standard_B2s_v2   --query "[].{Size:name,Restrictions:restrictions}"   --output json
az network vnet create   --resource-group puppet-capstone-rg   --name puppet-vnet   --location centralindia   --address-prefix 10.0.0.0/16   --subnet-name puppet-subnet   --subnet-prefix 10.0.1.0/24
az network nsg create   --resource-group puppet-capstone-rg   --name puppet-nsg   --location centralindia
MYIP=$(curl -s https://api.ipify.org)
echo "Cloud Shell IP: $MYIP"
az network nsg rule create   --resource-group puppet-capstone-rg   --nsg-name puppet-nsg   --name Allow-SSH-Primary   --priority 100   --direction Inbound   --access Allow   --protocol Tcp   --source-address-prefixes "$MYIP/32"   --source-port-ranges '*'   --destination-address-prefixes '*'   --destination-port-ranges 22
az network vnet subnet update   --resource-group puppet-capstone-rg   --vnet-name puppet-vnet   --name puppet-subnet   --network-security-group puppet-nsg
ls -la ~/.ssh
ssh-keygen -t ed25519   -f ~/.ssh/puppet_azure_key   -C "puppet-capstone"
SSH_KEY="$HOME/.ssh/puppet_azure_key.pub"
cat "$SSH_KEY"
az vm image list   --location centralindia   --publisher resf   --all   --query "[?contains(offer, 'rocky')].[publisher,offer,sku,version]"   --output table
az vm image list   --location centralindia   --publisher Canonical   --offer 0001-com-ubuntu-server-jammy   --all   --query "[?contains(sku, '22_04')].[publisher,offer,sku,version]"   --output table
if [ ! -f ~/.ssh/puppet_azure_key ]; then   ssh-keygen -t ed25519     -f ~/.ssh/puppet_azure_key     -C "puppet-capstone"     -N ""; fi
SSH_KEY="$HOME/.ssh/puppet_azure_key.pub"
test -f "$SSH_KEY" && echo "SSH key ready"
az network vnet show   -g puppet-capstone-rg   -n puppet-vnet   --query "{VNet:name,AddressSpace:addressSpace.addressPrefixes}"   -o table
az network nsg show   -g puppet-capstone-rg   -n puppet-nsg   --query "{NSG:name,Rules:securityRules[].name}"   -o json
ls -l ~/.ssh/puppet_azure_key*
az vm image list   --location centralindia   --publisher resf   --all   --query "[?contains(offer, 'rocky') && contains(sku, '9')].[urn:urn,offer:offer,sku:sku,version:version]"   -o table
az vm image list   --location centralindia   --publisher Canonical   --offer 0001-com-ubuntu-server-jammy   --all   --query "[?contains(sku, '22_04')].[urn:urn,sku:sku,version:version]"   -o table
az vm list-usage   --location centralindia   --query "[?contains(name.value, 'cores')].[name.localizedValue,currentValue,limit]"   -o table
az vm image list   --location centralindia   --publisher resf   --all   --output table
az vm image list   --location centralindia   --publisher Canonical   --offer 0001-com-ubuntu-server-jammy   --all   --output table
az vm list-usage   --location centralindia   --output table
az network vnet subnet show   --resource-group puppet-capstone-rg   --vnet-name puppet-vnet   --name puppet-subnet   --output json
az vm image list   --location centralindia   --publisher resf   --all   --output json > rocky-images.json
grep -i -E '"offer"|"sku"|"urn"' rocky-images.json | head -40
az vm image list   --location centralindia   --publisher Canonical   --offer 0001-com-ubuntu-server-jammy   --all   --output json > ubuntu-images.json
grep -i -E '"offer"|"sku"|"urn"' ubuntu-images.json | head -40
az vm list-usage   --location centralindia   --output jsonc
az provider show   --namespace Microsoft.Compute   --query registrationState   --output tsv
az provider register   --namespace Microsoft.Compute   --wait
az provider show   --namespace Microsoft.Compute   --query registrationState   --output tsv
az vm image list   --location centralindia   --publisher resf   --all   --output json > rocky-images.json
grep -i -B 3 -A 3 'rockylinux-x86_64-9' rocky-images.json
az vm image show   --location centralindia   --urn Canonical:0001-com-ubuntu-server-jammy:22_04-lts:latest   --output table
az vm list-usage   --location centralindia   --output table
python3 - <<'PY'
import json

with open("rocky-images.json") as f:
    images = json.load(f)

for image in images:
    offer = image.get("offer", "")
    sku = image.get("sku", "")
    urn = image.get("urn", "")

    if "rocky" in offer.lower() and "9" in sku and "aarch64" not in urn.lower():
        print("URN:", urn)
        print("Offer:", offer)
        print("SKU:", sku)
        print("Version:", image.get("version"))
        print("-" * 50)
PY

az vm list-skus   --location centralindia   --size Standard_D4s_v5   --all   -o json
az vm list-skus   --location centralindia   --size Standard_B2s_v2   --all   -o json
RG="puppet-capstone-rg"
LOCATION="centralindia"
VNET="puppet-vnet"
SUBNET="puppet-subnet"
NSG="puppet-nsg"
VM="puppet-primary"
VM_SIZE="Standard_D4s_v5"
PRIVATE_IP="10.0.1.10"
SSH_KEY="$HOME/.ssh/puppet_azure_key.pub"
echo "Resource Group: $RG"
echo "VM: $VM"
echo "Private IP: $PRIVATE_IP"
echo "SSH Key: $SSH_KEY"
test -f "$SSH_KEY" && echo "SSH key verified"
RG="puppet-capstone-rg"
LOCATION="centralindia"
VNET="puppet-vnet"
SUBNET="puppet-subnet"
NSG="puppet-nsg"
VM="puppet-primary"
VM_SIZE="Standard_D4s_v5"
PRIVATE_IP="10.0.1.10"
ADMIN_USER="azureuser"
SSH_KEY="$HOME/.ssh/puppet_azure_key.pub"
ROCKY_IMAGE="resf:rockylinux-x86_64:9-base:9.9.20261112"
az vm image show   --location "$LOCATION"   --urn "$ROCKY_IMAGE"   --query "{Architecture:architecture,OS:osType,Version:version}"   --output table
MYIP=$(curl -s https://api.ipify.org)
echo "Current Cloud Shell IP: $MYIP"
az network nsg rule update   --resource-group "$RG"   --nsg-name "$NSG"   --name Allow-SSH-Primary   --source-address-prefixes "$MYIP/32"
az vm create   --resource-group "$RG"   --name "$VM"   --location "$LOCATION"   --image "$ROCKY_IMAGE"   --size "$VM_SIZE"   --admin-username "$ADMIN_USER"   --authentication-type ssh   --ssh-key-values "$SSH_KEY"   --vnet-name "$VNET"   --subnet "$SUBNET"   --nsg ""   --private-ip-address "$PRIVATE_IP"   --public-ip-address puppet-primary-pip   --public-ip-sku Standard   --os-disk-size-gb 64   --storage-sku StandardSSD_LRS   --output table
az vm list -d   --resource-group puppet-capstone-rg   --query "[].{Name:name,Status:powerState,PrivateIP:privateIps,PublicIP:publicIps,Size:hardwareProfile.vmSize}"   --output table
PUPPET_PUBLIC_IP=$(az vm show -d \
  -g puppet-capstone-rg \
  -n puppet-primary \
  --query publicIps \
  -o tsv)
echo "$PUPPET_PUBLIC_IP"
ssh -i ~/.ssh/puppet_azure_key   azureuser@"$PUPPET_PUBLIC_IP"
hostnamectl
cat /etc/os-release
uname -m
sudo hostnamectl set-hostname puppet.fincore.internal
hostname -f
RG="puppet-capstone-rg"
LOCATION="centralindia"
VNET="puppet-vnet"
SUBNET="puppet-subnet"
NSG="puppet-nsg"
VM="puppet-primary"
VM_SIZE="Standard_D4s_v5"
PRIVATE_IP="10.0.1.10"
ADMIN_USER="azureuser"
SSH_KEY="$HOME/.ssh/puppet_azure_key.pub"
ROCKY_IMAGE="resf:rockylinux-x86_64:9-base:9.9.20261112"
az vm image terms show   --urn "$ROCKY_IMAGE"   --output table
az vm image terms accept   --urn "$ROCKY_IMAGE"   --output table
az vm create   --resource-group "$RG"   --name "$VM"   --location "$LOCATION"   --image "$ROCKY_IMAGE"   --size "$VM_SIZE"   --admin-username "$ADMIN_USER"   --authentication-type ssh   --ssh-key-values "$SSH_KEY"   --vnet-name "$VNET"   --subnet "$SUBNET"   --nsg ""   --private-ip-address "$PRIVATE_IP"   --public-ip-address puppet-primary-pip   --public-ip-sku Standard   --os-disk-size-gb 64   --storage-sku StandardSSD_LRS   --output table
az vm list -d   --resource-group "$RG"   --query "[].{Name:name,Status:powerState,PrivateIP:privateIps,PublicIP:publicIps,Size:hardwareProfile.vmSize}"   --output table
PUPPET_PUBLIC_IP=$(az vm show -d \
  -g "$RG" \
  -n "$VM" \
  --query publicIps -o tsv)
echo "$PUPPET_PUBLIC_IP"
ssh -i ~/.ssh/puppet_azure_key   azureuser@"$PUPPET_PUBLIC_IP"
getent ahostsv4 puppet.fincore.internal
hostname -f
sudo dnf install -y java-21-openjdk-headless
java -version
curl -I --connect-timeout 15 https://yum-puppetcore.puppet.com/public/puppet9-release-el-9.noarch.rpm
sudo rpm -Uvh https://yum-puppetcore.puppet.com/public/puppet9-release-el-9.noarch.rpm
sudo dnf clean all
sudo dnf repolist
sudo dnf info puppetserver
java -version
sudo dnf repolist
sudo dnf info puppetserver
ssh -i ~/.ssh/puppet_azure_key azureuser@20.207.206.204
sudo grep -rl 'yum-puppetcore.puppet.com' /etc/yum.repos.d/
ssh -i ~/.ssh/puppet_azure_key azureuser@20.207.206.204
sudo grep -rl 'yum-puppetcore.puppet.com' /etc/yum.repos.d/
ssh -i ~/.ssh/puppet_azure_key azureuser@20.207.206.204
az network nsg rule list   --resource-group puppet-capstone-rg   --nsg-name puppet-nsg   --output table
az network nsg rule create   --resource-group puppet-capstone-rg   --nsg-name puppet-nsg   --name Allow-Puppet-8140-Internal   --priority 110   --direction Inbound   --access Allow   --protocol Tcp   --source-address-prefixes 10.0.1.0/24   --source-port-ranges '*'   --destination-address-prefixes 10.0.1.0/24   --destination-port-ranges 8140
az network nsg rule list   --resource-group puppet-capstone-rg   --nsg-name puppet-nsg   --output table
az network private-dns zone list   --resource-group puppet-capstone-rg   --output table
az network vnet show   --resource-group puppet-capstone-rg   --name puppet-vnet   --query "{Name:name,AddressSpace:addressSpace.addressPrefixes,Location:location}"   --output table
az network vnet subnet show   --resource-group puppet-capstone-rg   --vnet-name puppet-vnet   --name puppet-subnet   --query "{Name:name,AddressPrefix:addressPrefix,NSG:networkSecurityGroup.id}"   --output table
az network private-dns zone create   --resource-group puppet-capstone-rg   --name fincore.internal
az network private-dns link vnet create   --resource-group puppet-capstone-rg   --zone-name fincore.internal   --name puppet-vnet-link   --virtual-network puppet-vnet   --registration-enabled false
az network private-dns link vnet list   --resource-group puppet-capstone-rg   --zone-name fincore.internal   --output table
az network private-dns record-set a create   --resource-group puppet-capstone-rg   --zone-name fincore.internal   --name puppet
az network private-dns record-set a add-record   --resource-group puppet-capstone-rg   --zone-name fincore.internal   --record-set-name puppet   --ipv4-address 10.0.1.10
az network private-dns record-set a list   --resource-group puppet-capstone-rg   --zone-name fincore.internal   --output table
az network vnet show   --resource-group puppet-capstone-rg   --name puppet-vnet   --query "dhcpOptions.dnsServers"   --output json
az network private-dns record-set a list   --resource-group puppet-capstone-rg   --zone-name fincore.internal   --query "[].{Name:name,FQDN:fqdn,IP:aRecords[0].ipv4Address,TTL:ttl}"   --output table
ssh -i ~/.ssh/puppet_azure_key azureuser@20.207.206.204
az vm list -d   --resource-group puppet-capstone-rg   --query "[].{VMName:name,PowerState:powerState,PrivateIP:privateIps,PublicIP:publicIps,Size:hardwareProfile.vmSize}"   --output table
az vm list-usage   --location centralindia   --output table
RG="puppet-capstone-rg"
LOCATION="centralindia"
VNET="puppet-vnet"
SUBNET="puppet-subnet"
ADMIN_USER="azureuser"
SSH_KEY="$HOME/.ssh/puppet_azure_key.pub"
ROCKY_IMAGE="resf:rockylinux-x86_64:9-base:9.9.20261112"
ls -l "$SSH_KEY"
az vm create   --resource-group "$RG"   --name lb01   --location "$LOCATION"   --size Standard_B2s_v2   --image "$ROCKY_IMAGE"   --admin-username "$ADMIN_USER"   --ssh-key-values "$SSH_KEY"   --vnet-name "$VNET"   --subnet "$SUBNET"   --private-ip-address 10.0.1.11   --public-ip-address lb01-pip   --public-ip-sku Standard   --public-ip-allocation-method Static   --storage-sku StandardSSD_LRS   --output table
--public-ip-allocation-method Static
az vm create   --resource-group "$RG"   --name lb01   --location "$LOCATION"   --size Standard_B2s_v2   --image "$ROCKY_IMAGE"   --admin-username "$ADMIN_USER"   --ssh-key-values "$SSH_KEY"   --vnet-name "$VNET"   --subnet "$SUBNET"   --private-ip-address 10.0.1.11   --public-ip-address lb01-pip   --public-ip-sku Standard   --storage-sku StandardSSD_LRS   --output table
az vm list -d   --resource-group "$RG"   --query "[].{VMName:name,PowerState:powerState,PrivateIP:privateIps,PublicIP:publicIps,Size:hardwareProfile.vmSize}"   --output table
ls -l ~/.ssh/puppet_azure_key
RG="puppet-capstone-rg"
LOCATION="centralindia"
VNET="puppet-vnet"
SUBNET="puppet-subnet"
ADMIN_USER="azureuser"
SSH_KEY="$HOME/.ssh/puppet_azure_key.pub"
ROCKY_IMAGE="resf:rockylinux-x86_64:9-base:9.9.20261112"
UBUNTU_IMAGE="Canonical:0001-com-ubuntu-server-jammy:22_04-lts:latest"
ls -l "$SSH_KEY"
az vm create   --resource-group "$RG"   --name lb02   --location "$LOCATION"   --size Standard_B2s_v2   --image "$ROCKY_IMAGE"   --admin-username "$ADMIN_USER"   --ssh-key-values "$SSH_KEY"   --vnet-name "$VNET"   --subnet "$SUBNET"   --private-ip-address 10.0.1.12   --public-ip-address lb02-pip   --public-ip-sku Standard   --storage-sku StandardSSD_LRS   --output table
az vm list -d   --resource-group "$RG"   --query "[].{VMName:name,PowerState:powerState,PrivateIP:privateIps,PublicIP:publicIps,Size:hardwareProfile.vmSize}"   --output table
az vm list -d   --resource-group "$RG"   --query "[].{VMName:name,PowerState:powerState,PrivateIP:privateIps,PublicIP:publicIps,Size:hardwareProfile.vmSize}"   --output table
az vm create   --resource-group "$RG"   --name web01   --location "$LOCATION"   --size Standard_B2s_v2   --image "$UBUNTU_IMAGE"   --admin-username "$ADMIN_USER"   --ssh-key-values "$SSH_KEY"   --vnet-name "$VNET"   --subnet "$SUBNET"   --private-ip-address 10.0.1.21   --public-ip-address web01-pip   --public-ip-sku Standard   --storage-sku StandardSSD_LRS   --output table
az vm create   --resource-group "$RG"   --name web02   --location "$LOCATION"   --size Standard_B2s_v2   --image "$UBUNTU_IMAGE"   --admin-username "$ADMIN_USER"   --ssh-key-values "$SSH_KEY"   --vnet-name "$VNET"   --subnet "$SUBNET"   --private-ip-address 10.0.1.22   --public-ip-address web02-pip   --public-ip-sku Standard   --storage-sku StandardSSD_LRS   --output table
az vm create   --resource-group "$RG"   --name web03   --location "$LOCATION"   --size Standard_B2s_v2   --image "$UBUNTU_IMAGE"   --admin-username "$ADMIN_USER"   --ssh-key-values "$SSH_KEY"   --vnet-name "$VNET"   --subnet "$SUBNET"   --private-ip-address 10.0.1.23   --public-ip-address web03-pip   --public-ip-sku Standard   --storage-sku StandardSSD_LRS   --output table
az vm create   --resource-group "$RG"   --name web04   --location "$LOCATION"   --size Standard_B2s_v2   --image "$UBUNTU_IMAGE"   --admin-username "$ADMIN_USER"   --ssh-key-values "$SSH_KEY"   --vnet-name "$VNET"   --subnet "$SUBNET"   --private-ip-address 10.0.1.24   --public-ip-address web04-pip   --public-ip-sku Standard   --storage-sku StandardSSD_LRS   --output table
az vm list -d   --resource-group "$RG"   --query "[].{VMName:name,PowerState:powerState,PrivateIP:privateIps,PublicIP:publicIps,Size:hardwareProfile.vmSize}"   --output table
az vm create   --resource-group "$RG"   --name db01   --location "$LOCATION"   --size Standard_B2s_v2   --image "$ROCKY_IMAGE"   --admin-username "$ADMIN_USER"   --ssh-key-values "$SSH_KEY"   --vnet-name "$VNET"   --subnet "$SUBNET"   --private-ip-address 10.0.1.31   --public-ip-address db01-pip   --public-ip-sku Standard   --storage-sku StandardSSD_LRS   --output table
az vm create   --resource-group "$RG"   --name db02   --location "$LOCATION"   --size Standard_B2s_v2   --image "$ROCKY_IMAGE"   --admin-username "$ADMIN_USER"   --ssh-key-values "$SSH_KEY"   --vnet-name "$VNET"   --subnet "$SUBNET"   --private-ip-address 10.0.1.32   --public-ip-address db02-pip   --public-ip-sku Standard   --storage-sku StandardSSD_LRS   --output table
az vm list -d   --resource-group "$RG"   --query "[].{VMName:name,PowerState:powerState,PrivateIP:privateIps,PublicIP:publicIps,Size:hardwareProfile.vmSize}"   --output table
ssh -i ~/.ssh/puppet_azure_key azureuser@40.80.95.50
ssh -i ~/.ssh/puppet_azure_key azureuser@20.207.206.204
ssh -i ~/.ssh/puppet_azure_key azureuser@40.80.95.50
xit
ssh -i ~/.ssh/puppet_azure_key azureuser@20.207.206.204
sudo grep -E '^gpgcheck=|^gpgkey=|^repo_gpgcheck='   /etc/yum.repos.d/puppet9-release.repo
ssh -i ~/.ssh/puppet_azure_key azureuser@20.207.206.204
sudo dnf install -y git
az account show --output table
az network private-dns record-set a list   --resource-group puppet-capstone-rg   --zone-name fincore.internal   --output table
az network private-dns record-set a add-record   -g puppet-capstone-rg -z fincore.internal -n db01 -a 10.0.1.31
az network private-dns record-set a list   --resource-group puppet-capstone-rg   --zone-name fincore.internal   --query "[].{Name:name,FQDN:fqdn,IP:aRecords[0].ipv4Address}"   --output table
az network private-dns record-set a add-record -g puppet-capstone-rg -z fincore.internal -n lb01 -a 10.0.1.11
az network private-dns record-set a add-record -g puppet-capstone-rg -z fincore.internal -n lb02 -a 10.0.1.12
az network private-dns record-set a add-record -g puppet-capstone-rg -z fincore.internal -n web01 -a 10.0.1.21
az network private-dns record-set a add-record -g puppet-capstone-rg -z fincore.internal -n web02 -a 10.0.1.22
az network private-dns record-set a add-record -g puppet-capstone-rg -z fincore.internal -n web03 -a 10.0.1.23
az network private-dns record-set a add-record -g puppet-capstone-rg -z fincore.internal -n web04 -a 10.0.1.24
az network private-dns record-set a add-record -g puppet-capstone-rg -z fincore.internal -n db02 -a 10.0.1.32
az network private-dns record-set a list   --resource-group puppet-capstone-rg   --zone-name fincore.internal   --query "[].{Name:name,FQDN:fqdn,IP:aRecords[0].ipv4Address}"   --output table
az vm list-ip-addresses   --resource-group puppet-capstone-rg   --name lb01   --query "[0].virtualMachine.network.publicIpAddresses[0].ipAddress"   --output tsv
ssh -i ~/.ssh/puppet_azure_key azureuser@<LB01_PUBLIC_IP>
ssh -i ~/.ssh/puppet_azure_key azureuser@10.0.1.11
az vm list-ip-addresses   --resource-group puppet-capstone-rg   --name lb01   --query "[0].virtualMachine.network.publicIpAddresses[0].ipAddress"   --output tsv
ssh -i ~/.ssh/puppet_azure_key azureuser@40.80.95.50
ssh -i ~/.ssh/puppet_azure_key azureuser@20.207.206.204
ssh -i ~/.ssh/puppet_azure_key azureuser@40.80.95.50
sudo cat /etc/puppetlabs/code/environments/development/site/role/manifests/load_balancer.pp
ssh -i ~/.ssh/puppet_azure_key azureuser@40.80.95.50
ssh -i ~/.ssh/puppet_azure_key azureuser@20.207.206.204
sudo /opt/puppetlabs/puppet/bin/r10k deploy environment development --modules -v
ssh -i ~/.ssh/puppet_azure_key azureuser@40.80.95.50
echo $SHELL
history | tail -30
ls -lh ~/.bash_history
grep -n '^#' ~/.bash_history | tail -20
history -a
