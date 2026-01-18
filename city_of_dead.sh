#!/bin/bash

clear
echo "CITY OF THE DEAD"
echo "----------------"
echo "Installing tools..."

pkg update -y
pkg install wget unzip nmap proot-distro -y

echo "Installing Ngrok..."
wget https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-linux-arm64.zip
unzip ngrok-v3-stable-linux-arm64.zip
chmod +x ngrok
mv ngrok $PREFIX/bin/
rm ngrok-v3-stable-linux-arm64.zip

echo "Installing Kali NetHunter (minimal)..."
proot-distro install nethunter

echo "Done."

