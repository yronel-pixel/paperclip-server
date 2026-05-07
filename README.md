# Paperclip Server Docker Image

Image Docker pre-construite pour Paperclip.

## Utilisation avec Coolify

1. Creer un nouveau service dans Coolify
2. Utiliser l image : `ghcr.io/USERNAME/paperclip-server:latest`
3. Configurer les variables d environnement
4. Deployer

## Variables d environnement

| Variable | Description | Defaut |
|----------|-------------|--------|
| PORT | Port du serveur | 3000 |
| NODE_ENV | Environnement Node.js | production |
| DATABASE_URL | URL PostgreSQL | - |
| REDIS_URL | URL Redis | - |
