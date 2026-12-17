#!/bin/bash
# Task 4 - UFW firewall commands (run with sudo privileges)
sudo apt update && sudo apt install ufw -y
sudo ufw enable                       # turn the firewall on
sudo ufw status numbered              # 2. list current rules
sudo ufw deny 23/tcp                  # 3. block inbound Telnet
sudo ufw status numbered              # confirm the rule
# 4. test: telnet <LAN-IP> 23   (from another device)  -> should fail
sudo ufw allow 22/tcp                 # 5. allow SSH
sudo ufw status verbose
sudo ufw delete deny 23/tcp           # 6. remove test rule
sudo ufw status numbered              # back to original state
