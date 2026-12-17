:: Run in Command Prompt as Administrator
netsh advfirewall show allprofiles
netsh advfirewall firewall show rule name=all
:: Block inbound port 23 (Telnet)
netsh advfirewall firewall add rule name="Block Telnet 23" dir=in action=block protocol=TCP localport=23
:: Test (needs Telnet client): telnet <your-ip> 23
:: Allow SSH port 22
netsh advfirewall firewall add rule name="Allow SSH 22" dir=in action=allow protocol=TCP localport=22
:: Remove the test block rule
netsh advfirewall firewall delete rule name="Block Telnet 23"
