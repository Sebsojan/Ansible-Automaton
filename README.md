# Ansible-Automaton with Terraform
Azure infrastructure provisioning with Terraform and configuration management using Ansible.

## Project Overview

This project demonstrates automated infrastructure provisioning on Microsoft Azure using Terraform and configuration management using Ansible.

Terraform provisions Azure resources, while Ansible configures Linux servers, installs Nginx, creates users, and deploys custom web pages.

## Architecture

- Ansible Control Node: Ubuntu 24.04 running on WSL
- Managed Nodes: Two Azure Ubuntu Linux virtual machines
- Infrastructure Provisioning: Terraform
- Configuration Management: Ansible
- Web Server: Nginx
- Cloud Platform: Microsoft Azure

## Project Structure

```text
AnsibleLab/
├── ansible.cfg
├── inventory.ini
├── group_vars/
├── roles/
│   ├── common/
│   │   └── tasks/main.yml
│   ├── users/
│   │   └── tasks/main.yml
│   └── nginx/
│       ├── handlers/main.yml
│       ├── tasks/main.yml
│       └── templates/index.html.j2
└── site.yml
