#!/usr/bin/env bash
set -e

source /etc/kolla/admin-openrc.sh

# 1. Upload Cirros cloud image to Glance
curl -L -o cirros-0.6.2-x86_64-disk.img https://cirros-cloud.net
openstack image create "cirros-0.6.2" --file cirros-0.6.2-x86_64-disk.img --disk-format qcow2 --container-format bare --public

# 2. Create compute flavor
openstack flavor create --ram 512 --disk 1 --vcpus 1 m1.tiny

# 3. Create tenant private network & subnet
openstack network create private-net
openstack subnet create --network private-net --subnet-range 192.168.100.0/24 --gateway 192.168.100.1 --dns-nameserver 8.8.8.8 private-subnet

# 4. Configure default security group (ICMP + SSH)
openstack security group rule create --proto icmp default
openstack security group rule create --proto tcp --dst-port 22 default

# 5. Launch cloud VM instance
openstack server create --flavor m1.tiny --image cirros-0.6.2 --network private-net my-first-cloud-vm
openstack server list
