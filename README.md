# Task 4: Setup and Use a Firewall on Windows/Linux

## Objective
Configure and test basic firewall rules to allow or block traffic.

## Tools
- **UFW (Uncomplicated Firewall)** on Linux (Ubuntu/Kali)
- Windows Defender Firewall (`netsh advfirewall`) - alternative commands included below

## Files in this repo
| File | Purpose |
|------|---------|
| `README.md` | Steps, commands and summary |
| `ufw_commands.sh` | All UFW commands used, in order |
| `windows_firewall_commands.bat` | Equivalent Windows commands |
| `firewall_rules_output.txt` | Rule listings before / during / after |
| `screenshots/` | Screenshots of the terminal output |

## Steps Performed (Linux / UFW)

### 1. Open the firewall tool
```bash
sudo apt update && sudo apt install ufw -y
sudo ufw enable
```

### 2. List current rules
```bash
sudo ufw status numbered
sudo ufw status verbose
```

### 3. Block inbound traffic on port 23 (Telnet)
```bash
sudo ufw deny 23/tcp
```

### 4. Test the block rule
```bash
# Start a local listener on port 23 (needs a separate terminal)
sudo nc -lvnp 23
# From another terminal, try connecting:
telnet 127.0.0.1 23        # or: nc -zv <your-ip> 23
```
Remote machines (and traffic arriving through the network interface) are refused/time out because the rule drops inbound packets to port 23.
> Note: connections from 127.0.0.1 use the loopback interface, which UFW allows by default (`before.rules`). For a true test, connect from another device or use your machine's LAN IP.

### 5. Allow SSH (port 22)
```bash
sudo apt install openssh-server -y
sudo ufw allow 22/tcp
sudo ufw status
```

### 6. Remove the test block rule (restore original state)
```bash
sudo ufw delete deny 23/tcp
sudo ufw status numbered
```

### 7. Commands documented
See `ufw_commands.sh`. Windows equivalents are in `windows_firewall_commands.bat`
(GUI path: *Windows Defender Firewall with Advanced Security -> Inbound Rules -> New Rule -> Port -> TCP 23 -> Block the connection*).

## Screenshots
![Block port 23](screenshots/01_block_port23.png)
![Allow SSH + iptables rules](screenshots/02_allow_ssh_and_iptables.png)
![Test rule removed](screenshots/03_remove_test_rule.png)

## Summary: How a firewall filters traffic
A firewall inspects each network packet and compares it with an ordered list of rules (direction, protocol, port, source/destination IP). The first matching rule decides the action: **allow**, **deny/drop**, or **reject**. If nothing matches, the default policy applies (UFW: deny incoming, allow outgoing). Blocking port 23 stops insecure, unencrypted Telnet access, while allowing port 22 permits encrypted SSH. Stateful firewalls like UFW (iptables/nftables) also track connections, so replies to allowed outgoing traffic are let back in automatically.

## Outcome
Learned basic firewall management: listing, adding, testing and removing rules, and how traffic filtering works.
