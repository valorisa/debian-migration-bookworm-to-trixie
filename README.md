# Migration Debian 12 (Bookworm) vers Debian 13 (Trixie)

Ce projet fournit un script bash complet et commenté pour automatiser la **migration d'une machine Debian 12 "Bookworm" vers Debian 13 "Trixie"** en suivant les conseils et bonnes pratiques de Florian Burnel (IT-Connect).

---

## Objectif

Faciliter la mise à niveau sécurisée et ordonnée de Debian 12 vers Debian 13, incluant :
- Sauvegarde complète avant migration,
- Vérification et mise à jour préalable,
- Gestion des paquets tiers et dépôts spéciaux,
- Modification robuste des listes de paquets,
- Mise à niveau progressive,
- Nettoyage post-migration.

---

## Utilisation

1. Clonez ce dépôt :
   ```
   git clone https://github.com/valorisa/debian-migration-bookworm-to-trixie.git
   cd debian-migration-bookworm-to-trixie
   ```

2. Rendre le script exécutable :
   ```
   chmod +x migrate-bookworm-to-trixie.sh
   ```

3. Exécutez le script avec privilèges root :
   ```
   sudo ./migrate-bookworm-to-trixie.sh
   ```

---

## Pré-requis

- Système Debian 12 à jour (de préférence x.x.11).
- Accès root / sudo.
- Espace disque suffisant (plusieurs Go pour télécharger les nouveaux paquets).
- Connexion Internet stable.

---

## Avertissements

- **Sauvegardez vos données avant toute opération** (le script inclut une étape de sauvegarde).
- Testez préférentiellement sur une machine virtuelle ou clone avant de faire la migration en production.
- Suivez attentivement les invites et vérifiez les questions pendant la mise à niveau.

---

## Licence

Ce projet est distribué sous licence MIT - faites-en bon usage.

---

## Auteur

Initié par valorisa d’après les conseils de Florian Burnel.  
Contact : [https://www.github.com/valorisa](https://www.github.com/valorisa)

---

## Script

Voir fichier `migrate-bookworm-to-trixie.sh` pour le script complet.
