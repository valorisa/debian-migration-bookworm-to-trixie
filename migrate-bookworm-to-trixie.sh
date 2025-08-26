#!/bin/bash
set -e

# 1. PRÉPARATION & SAUVEGARDE

echo "== [SAUVEGARDE] Génération liste des paquets installés =="
dpkg --get-selections > ~/package-list-bookworm.txt

echo "== [SAUVEGARDE] Création d'une archive de sauvegarde =="
sudo tar czf ~/before-upgrade-bookworm-$(date +%F).tar.gz \
    --exclude=/home/*/.cache \
    --exclude=~/before-upgrade-bookworm-*.tar.gz \
    --exclude=/dev --exclude=/run --exclude=/mnt --exclude=/proc \
    --exclude=/sys --exclude=/tmp --exclude=/media --exclude=/lost+found \
    /etc /var /home

echo "== [INFO] Sauvegarde prête. Transférez-la sur un support externe."

# 2. VÉRIFICATION DE LA SITUATION ACTUELLE

echo "== [CHECK] Vérification de la version =="
lsb_release -a
cat /etc/debian_version

echo "== [APT] Mise à jour complète de Debian 12 =="
sudo apt update
sudo apt upgrade -y
sudo apt full-upgrade -y
sudo apt autoremove --purge -y
sudo reboot

# Reboot nécessaire, reconnectez-vous puis relancez le script ici !

# 3. ANALYSE DES PAQUETS/DÉPÔTS SPÉCIAUX ET VERROUS

echo "== [CHECK] Paquets hors dépôts officiels =="
apt list --installed | grep '\[installé,local\]'
echo "== [CHECK] Vérification des paquets bloqués =="
apt-mark showhold

read -p "Corrigez les paquets bloqués/tiers si besoin, puis appuyez sur [Entrée] pour continuer"

# 4. SAUVEGARDE ET ÉDITION DES SOURCES DE DÉPÔTS

echo "== [SAUVEGARDE] des sources.list == "
sudo cp /etc/apt/sources.list ~/sources.list.BK.bookworm
sudo cp -r /etc/apt/sources.list.d ~/sources.list.d.BK.bookworm

echo "== [REPLACE] Migration Bookworm vers Trixie =="
sudo sed -i 's/bookworm/trixie/gI' /etc/apt/sources.list
sudo find /etc/apt/sources.list.d -type f -exec \
    sed -i 's/bookworm/trixie/gI' {} \;

echo "Vérifiez que vos sections non-free/non-free-firmware sont bien présentes si besoin !"

read -p "Veuillez vérifier vos fichiers sources en manuel si besoin puis tapez [Entrée]"

# 5. MISE À NIVEAU VERS DEBIAN 13

echo "== [APT] Mise à jour de l'index des paquets =="
sudo apt update

echo "== [RECOMMANDÉ] Mise à niveau minimale avant full upgrade =="
sudo apt upgrade --without-new-pkgs -y

echo "== [MAIN UPGRADE] Lancement de la migration complète =="
sudo apt full-upgrade -y

echo "== [REDÉMARRAGE] Redémarrage du système pour finir la migration =="
sudo reboot

# Reconnectez-vous et poursuivez la post-migration !

# 6. FINALISATION ET NETTOYAGE

echo "== [NETTOYAGE] Suppression des paquets obsolètes et du cache =="
sudo apt autoremove --purge -y
sudo apt clean

echo "== [VÉRIF] Test des services personnalisés et vérification de la version =="
cat /etc/debian_version
lsb_release -a

# (Optionnel) Modernisation du format des sources
echo "== [OPTION] Modernisation du format des sources.list =="
sudo apt update
sudo apt-get modernize-sources

echo "== [MIGRATION TERMINÉE] N'oubliez pas de tester tous vos services spécifiques, et vérifiez les éventuelles alertes dans /var/log/apt ou via journalctl !"
