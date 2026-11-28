#!/bin/bash
# Host firewall hardening - Kali lab VM (192.168.65.128)
# Trusted lab subnet: 192.168.65.0/24

sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow from 192.168.65.0/24 to any port 8080 proto tcp  # test HTTP listener
sudo ufw allow from 192.168.65.0/24 to any port 22 proto tcp    # SSH (lab subnet only)
sudo ufw allow from 192.168.65.0/24 to any port 8443 proto tcp  # test TLS listener
sudo ufw enable
sudo ufw status verbose
