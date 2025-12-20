ansible-playbook -i inventory.ini 01_prerequisites.yml
ansible-playbook -i inventory.ini 02_app_deployment.yml --ask-vault-pass
ansible-playbook -i inventory.ini 03_security_and_cleanup.yml