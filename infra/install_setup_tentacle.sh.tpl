#!/bin/bash

instanceName="Tentacle"
targetName="${target_name}" # this name will be in octopus UI
apiKey="${api_key}"
environment="${env}"
space="${space_name}" # env in octopus
role="${role_name}" # tag
octopusCloudServer="https://bamboolab.octopus.app"

# install tentacle
sudo apt update && sudo apt install -y --no-install-recommends gnupg curl ca-certificates apt-transport-https && \
sudo install -m 0755 -d /etc/apt/keyrings && \
curl -fsSL https://apt.octopus.com/public.key | sudo gpg --dearmor -o /etc/apt/keyrings/octopus.gpg && \
sudo chmod a+r /etc/apt/keyrings/octopus.gpg && \
echo \
  "deb [arch="$(dpkg --print-architecture)" signed-by=/etc/apt/keyrings/octopus.gpg] https://apt.octopus.com/ \
  stable main" | \
  sudo tee /etc/apt/sources.list.d/octopus.list > /dev/null && \
sudo apt update && sudo apt install -y tentacle

# install docker
sudo apt install -y docker.io 
sudo usermod -aG docker ubuntu

# setup tentacle
# deregister tentacle it may exists
sudo /opt/octopus/tentacle/Tentacle deregister-from \
  --instance "$instanceName" \
  --server "$octopusCloudServer" || true

sudo /opt/octopus/tentacle/Tentacle create-instance --instance "$instanceName" --config "/etc/octopus/Tentacle/tentacle.config"
sudo /opt/octopus/tentacle/Tentacle new-certificate --instance "$instanceName" --if-blank
sudo /opt/octopus/tentacle/Tentacle configure --instance "$instanceName" --app "/home/Octopus/Applications" --noListen "True" --reset-trust
sudo /opt/octopus/tentacle/Tentacle register-with --instance "$instanceName" --server "$octopusCloudServer" \
  --name "$targetName" --comms-style "TentacleActive" --server-comms-port "10943" \
  --apiKey "$apiKey" --space "$space_name" --environment "$environment" --role "$role" --force
sudo /opt/octopus/tentacle/Tentacle service --instance "$instanceName" --install --start 
