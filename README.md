# Private Cloud Infrastructure Deployment with OpenStack & Kolla-Ansible

An automated, containerized *OpenStack Private Cloud (IaaS)* deployment using *Kolla-Ansible* and *Docker* on an Ubuntu Linux Server (All-in-One architecture).

This project demonstrates end-to-end private cloud engineering—from bare-VM networking and automated Ansible provisioning to tenant network isolation and cloud VM orchestration via both *Horizon Dashboard* and *OpenStack CLI*.

## Core Cloud Services Deployed
- *Keystone:* Identity, authentication, and role-based access control.
- *Nova & Placement:* Compute virtualization lifecycle management (QEMU/KVM).
- *Neutron:* Software-defined networking (SDN), private tenant subnets, and security groups.
- *Glance:* Cloud OS image registry and storage.
- *Horizon:* Web-based cloud management dashboard.
- *MariaDB & RabbitMQ:* Containerized state database and service message bus.

## Repository Structure
- config/globals.yml — Declarative Kolla-Ansible deployment configuration.
- scripts/provision-demo-vm.sh — Automated OpenStack CLI script to provision Glance images, flavors, Neutron private networks, security rules, and Nova VM instances.

## Deployment Workflow
1. Bootstrap host dependencies: kolla-ansible bootstrap-servers -i ./all-in-one
2. Validate environment & ports: kolla-ansible prechecks -i ./all-in-one
3. Pull containerized services: kolla-ansible pull -i ./all-in-one
4. Deploy OpenStack control & compute planes: kolla-ansible deploy -i ./all-in-one
5. Generate admin credentials: kolla-ansible post-deploy -i ./all-in-one

## Horizon Dashboard & Active VM Demo
![OpenStack Horizon Active VM](horizon-demo.png)
