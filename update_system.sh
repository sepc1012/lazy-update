#!/bin/bash

echo "clean ghost locks"
sudo rm -f /var/lib/dpkg/lock-frontend
sudo rm -f /var/lib/dpkg/lock


echo "reconfigure broken packages"
sudo dpkg --configure -a


echo "update list of repositories"
sudo apt update


echo "apply system updates"
sudo DEBIAN_FRONTEND=noninteractive apt upgrade -y


echo "clean residual package"
sudo apt autoremove -y
sudo apt clean

echo "Your system is updated, please verify normla functionality"
