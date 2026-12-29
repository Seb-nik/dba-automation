# DBA Automation – DBAD26

En simulerad databasdriftmiljö för kursen Automation och skripting.
Alla data, loggar och konfigurationsvärden är fiktiva. Ingen databashanterare behövs.

## Startfiler
- `logs/demo.log`: demonstrationslogg för lärarens exempel.
- `logs/database.log`: loggfil för studentens praktiska arbete.
- `config/database.conf`: simulerad konfiguration.
- `data/`: fiktiva CSV-filer för backupövningar.

## Körinstruktioner
Komplettera denna del med instruktioner för dina egna skript och playbooks under kursen.
Kör kommandon från projektets rotkatalog om inget annat anges.

Publicera aldrig autentiseringsuppgifter, känslig information eller verkliga personuppgifter.


bash scripts/analyze-log.sh
cat reports/errors.txt
wc -l reports/errors.txt

Running the script more than once doesnt double the output and cat/wc commands confirms that everything was working correctly.


grep '^backup_enabled=' config/database.conf
bash scripts/backups.sh

First command shows if backups are enabled. The script will then create a backup of the current database.conf and put it in backups/, update backups to enabled and then print the row where it says backups_enabled=true.

Running the script again doesn't change config/database.conf, but it will still replace the backup. An improvement would be to not make backups if no change is made.



## Playbook/Ansible

Playbook used is under ansible/playbook.yml using the inventory file in ansible/inventory.yml.

It will do 2 tasks when ran:

1. Create a folder in backup/managed with the permissions 750
2. Change max connections in config/database.conf to 150 and change the permissions to 640.
