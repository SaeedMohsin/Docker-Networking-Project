# Docker Multi-Network Application Architecture

## 1. Project Overview

This project demonstrates a multi-container application
architecture using Docker and Docker Compose.

The application consists of three main services:

- Frontend: Nginx
- Backend: Python Flask REST API
- Database: PostgreSQL

## 2. Technology Stack

- Docker
- Docker Compose
- Docker Bridge Networks
- Nginx
- Python
- Flask
- PostgreSQL
- Docker Volumes
- Linux

## 3. Application Architecture

The application uses two separate Docker networks.

### Frontend Network

The frontend and backend services communicate
through the frontend network.

### Backend Network

The backend and PostgreSQL database communicate
through the backend network.

The frontend cannot directly access the database.

## 4. Network Design

Frontend:
- Connected to frontend_network

Backend:
- Connected to frontend_network
- Connected to backend_network

Database:
- Connected to backend_network only

## 5. Database Persistence

PostgreSQL data is stored in a named Docker volume:

taskmanager_data

This allows database records to survive container
restarts and container replacement.

## 6. Security

- Database is not published to a host port.
- Frontend has no direct database network access.
- Backend handles database communication.
- Environment variables are used for configuration.

## 7. Health Checks

PostgreSQL uses Docker health checks.

The backend waits until the database becomes healthy
before starting.

## 8. Deployment

The complete application can be started using:

docker compose up -d --build

Check services:

docker compose ps

Stop services:

docker compose down

Note: Do not use docker compose down -v because
the database volume contains persistent data.
