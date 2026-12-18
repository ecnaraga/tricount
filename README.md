# Tricount
 
Application web de partage de dépenses entre amis, inspirée de Tricount : on crée un groupe, on ajoute les dépenses, et l'application calcule qui doit combien à qui, avec un nombre minimal de remboursements.
 
> 🚧 Projet en cours de développement.
 
## Fonctionnalités
 
- [ ] Création de groupes et invitation des membres par lien
- [ ] Ajout de dépenses avec répartition égale, par montants ou par pourcentages
- [ ] Calcul des soldes et des remboursements optimisés
- [ ] Synchronisation en temps réel entre les membres d'un groupe (WebSockets)
- [ ] Import d'un relevé bancaire CSV avec suggestion automatique de dépenses selon les mots clefs et les dates définies par le membre
 
## Stack technique
 
| Couche | Technologies |
|---|---|
| Frontend | React, TypeScript, Vite |
| Backend | Python, FastAPI, SQLAlchemy, Alembic |
| Base de données | PostgreSQL |
| Outils | Docker Compose, uv, pytest, Ruff, ESLint |
 
## Architecture
 
```
tricount/
├── backend/            API FastAPI
│   ├── app/
│   │   ├── main.py     Point d'entrée de l'API
│   │   └── domain/     Logique métier (soldes, remboursements), indépendante du framework
│   └── tests/
├── frontend/           Application React + TypeScript
├── docker-compose.yml  Services Docker (PostgreSQL)
└── .env.example        Variables d'environnement à copier dans .env
```
 
## Lancer le projet en local
 
### Prérequis
 
- [Docker](https://docs.docker.com/get-docker/) et Docker Compose
- [uv](https://docs.astral.sh/uv/) (gestion de Python et des dépendances)
- [Node.js](https://nodejs.org/) (version LTS)
 
### Installation
 
```bash
git clone <url-du-depot>
cd tricount
cp .env.example .env
```
 
### Démarrage
 
1. **Base de données**
 
   ```bash
   make all
   ```
 
   PostgreSQL est exposé sur le port **5433** de la machine (et non 5432), pour éviter les conflits avec une installation locale de PostgreSQL.
 
2. **Backend** (dans un premier terminal)
 
   ```bash
   make back
   ```
 
   L'API est disponible sur http://localhost:8000 et sa documentation interactive sur http://localhost:8000/docs.
 
3. **Frontend** (dans un second terminal)
 
   ```bash
   cd frontend
   npm install
   cd ..
   make front
   ```
 
   L'application est disponible sur http://localhost:5173. En développement, les requêtes vers `/api` sont redirigées vers le backend par le proxy de Vite.
 
## Tests
 
```bash
make back-tests
```
 
## Auteure
 
**Garance Lambey** · Développeuse fullstack, formée à 42 Paris
[GitHub](https://github.com/ecnaraga) · [LinkedIn](https://linkedin.com/in/garance-lambey-1b6128188)