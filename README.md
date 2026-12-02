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
```

## Ansible Roles
- Common: Performs basic system configuration.
- Users: Manages user accounts on the managed nodes.
- Nginx: Installs and configures Nginx and deploys a custom website.


Implementation
1. Provisioned Azure infrastructure using Terraform.
2. Configured SSH key-based authentication.
3. Set up Ansible inventory and configuration.
4. Verified connectivity using Ansible ping.
5. Executed the Ansible playbook against both managed nodes.
6. Deployed custom websites using Nginx.
7. Verified idempotency by running the playbook again.
8. Destroyed the Azure resources after completing the lab.
   
## Idempotency Verification

After successfully configuring both Azure Ubuntu virtual machines, the Ansible playbook was executed a second time to verify idempotency.

The second execution reported:

- `changed=0` on both managed nodes.
- No unnecessary configuration changes.
- Both servers remained in the desired state.

This confirms that the Ansible playbook is idempotent and can be safely executed repeatedly without making unnecessary changes when the desired configuration is already achieved.

The second execution reported changed=0 on both managed nodes, confirming that the configuration was already in the desired state.
Security
- SSH key-based authentication was used.
- Private keys and Terraform state files are excluded from version control.
- Azure resources were destroyed after testing.
  
Author


Sebastian Sojan



