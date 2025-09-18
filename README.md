# LifeLine - Backend Scaffold

This is a Node.js + Express backend scaffold for the LifeLine project.

## What is included
- Basic Express server
- MySQL connection (mysql2)
- Auth routes (register/login) with bcrypt + JWT
- Donor nearby endpoint (Haversine distance)
- Request CRUD (hospital requests)
- Dockerfile and docker-compose for local development with MySQL

## Quickstart (using Docker)
1. Copy `.env.example` to `.env` and edit values if needed.
2. Run: `docker compose up --build`
3. Backend will be available at `http://localhost:4000`

## If not using Docker
1. Install dependencies: `npm install`
2. Create a MySQL database and run `init.sql` to create tables.
3. Copy `.env.example` to `.env` and set variables.
4. Run: `npm start`
