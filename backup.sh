#!/bin/bash
# Script de sauvegarde nocturne - DémoCorp
# ⚠️ Dépôt de démonstration pédagogique : toutes les valeurs sont fictives
# et suivent les formats d'exemple des documentations officielles.

set -euo pipefail

# Envoi vers le bucket de backup (identifiants d'exemple AWS, non associés à un compte)
export AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE
export AWS_SECRET_ACCESS_KEY=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
export AWS_DEFAULT_REGION=eu-west-3

BACKUP_DIR="/var/backups/democorp"
STAMP=$(date +%F)

# Dump PostgreSQL (mot de passe fictif)
PGPASSWORD="PgB4ckupD3mo!2026" pg_dump -h db-prod.democorp.example -U svc_backup paiement_prod > "$BACKUP_DIR/paiement_${STAMP}.sql"

# Chiffrement et envoi S3
gpg --symmetric --batch --passphrase "GpgP4ssphr4seD3mo2026" "$BACKUP_DIR/paiement_${STAMP}.sql"
aws s3 cp "$BACKUP_DIR/paiement_${STAMP}.sql.gpg" "s3://democorp-backup/${STAMP}/"
