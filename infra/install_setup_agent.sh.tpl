#!/bin/bash

azureDevopsOrgUrl="https://dev.azure.com/BambooLab"
azureDevopsToken="${az_token}"
poolName="Default"
agentName="${agent_name}"

# update and install docker
sudo apt update -y 
sudo apt install -y docker.io 

sudo usermod -aG docker ubuntu

# setup agent
mkdir -p /myagent && cd /myagent
curl -O https://download.agent.dev.azure.com/agent/4.274.1/vsts-agent-linux-x64-4.274.1.tar.gz

tar zxf vsts-agent-linux-x64-4.274.1.tar.gz

sudo -u ubuntu ./config.sh --unattended \
  --url "$azureDevopsOrgUrl" \
  --auth pat --token "$azureDevopsToken" \
  --pool "$poolName" \
  --agent "$agentName" \
  --acceptTeeEula --replace

sudo ./svc.sh install ubuntu
sudo ./svc.sh start