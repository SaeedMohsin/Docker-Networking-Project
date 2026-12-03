# Docker Multi-Network Application Architecture

A multi-container application demonstrating Docker
networking, service isolation, persistent storage,
and container orchestration using Docker Compose.

## Project Overview

This project implements a three-tier application
architecture using Docker.

### Architecture

- Nginx: Frontend web server
- Flask: Backend REST API
- PostgreSQL: Relational database

## Technology Stack

- Docker
- Docker Compose
- Nginx
- Python
- Flask
- PostgreSQL
- Linux
- Bash Scripting

## Architecture Diagram

```text
             Browser
                |
                v
         Nginx Frontend
                |
        frontend_network
                |
                v
          Flask Backend
                |
         backend_network
                |
                v
          PostgreSQL DB
                |
                v
         taskmanager_data

