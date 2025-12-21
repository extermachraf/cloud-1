# Cloud-1: Automated WordPress Deployment with Ansible & Docker

## Project Overview
This project automates the deployment of a secure, production-ready WordPress stack using Ansible and Docker. It provisions a remote Ubuntu server, installs Docker, deploys WordPress, MariaDB, phpMyAdmin, and Nginx (with SSL), and applies security best practices—all with a single command.

### Key Concepts
- **Ansible Playbooks**: Automate server setup, application deployment, and security hardening.
- **Docker Compose**: Orchestrates WordPress, MariaDB, phpMyAdmin, and Nginx containers.
- **Secrets Management**: Sensitive variables (passwords, etc.) are stored in an encrypted Ansible Vault (`vars/secrets.yml`).
- **Firewall & SSL**: UFW firewall is configured, and self-signed SSL certificates are generated for HTTPS.
- **Persistent Data**: MariaDB and WordPress data are stored in persistent volumes on the server.

## Project Structure
- `inventory.ini` — Define your server IP and SSH key.
- `site.yml` — Main Ansible playbook (includes all steps).
- `01_prerequisites.yml` — Installs Docker and dependencies.
- `02_app_deployment.yml` — Deploys application files and runs Docker Compose.
- `03_security_and_cleanup.yml` — Configures firewall and SSL.
- `wordpres-configuration/` — Contains Docker Compose setup and service configs.
- `vars/secrets.yml` — Encrypted secrets (edit with `ansible-vault`).

## Quick Start

### 1. Configure Your Server IP
Edit `inventory.ini` and set your server's public IP and SSH key:

```
[webservers]
server_1 ansible_host=YOUR_SERVER_IP ansible_ssh_private_key_file=./secrets/server1.pem

[all:vars]
ansible_user=ubuntu
ansible_become=yes
```

### 2. Prepare Secrets
Edit secrets with:
```
ansible-vault edit vars/secrets.yml
```

### 3. Run the Playbook
Launch the full deployment with:
```
ansible-playbook -i inventory.ini site.yml --ask-vault-pass
```

- The playbook will:
  - Install Docker & dependencies
  - Copy and configure all application files
  - Deploy WordPress, MariaDB, phpMyAdmin, and Nginx (with SSL)
  - Set up firewall and security

### 4. Access Your Services
- **WordPress**: https://YOUR_SERVER_IP/
- **phpMyAdmin**: https://YOUR_SERVER_IP/phpmyadmin/

---
**Note:**
- The SSL certificate is self-signed (browser warning expected).
- All passwords and sensitive data are managed via Ansible Vault.
- For production, consider using real SSL certificates (e.g., Let's Encrypt).
