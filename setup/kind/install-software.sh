#!/bin/bash

# Install required software - docker
sudo apt update
sudo apt install -y docker.io
sudo usermod -G docker ubuntu

# Install kind
curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.33.0/kind-linux-amd64
chmod +x kind && sudo mv kind /usr/local/bin

# Install helm
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-4 | bash

#
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl && sudo mv kubectl /usr/local/bin

sudo git clone https://github.com/ahmetb/kubectx /usr/local/kubectx
sudo ln -s /usr/local/kubectx/kubectx /usr/local/bin/kubectx
sudo ln -s /usr/local/kubectx/kubens /usr/local/bin/kubens

ARCH=$(dpkg --print-architecture)
curl -LO "https://github.com/derailed/k9s/releases/latest/download/k9s_linux_${ARCH}.deb"
sudo apt install "./k9s_linux_${ARCH}.deb"
rm -f "./k9s_linux_${ARCH}.deb"

# For development, allows us to reroute DNS entries for local services
sudo apt install dnsmasq

printf "\n*********************************************************************\n"
printf "\nLog out of your jump host and log back in again to complete the setup\n"
printf "\n*********************************************************************\n"

