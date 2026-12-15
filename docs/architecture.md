# Architecture

## Boundaries
This repository owns the Forex Academy product and deploys independently. It has its own Django REST API, React web client, Flutter mobile client, PostgreSQL database, Redis broker/cache, and Celery workers. No code or database is shared with Forex Intelligence.

## Backend
The API is a modular Django project. Domain apps are organized around courses, tutoring, assessments, simulator, community, and mentorship. DRF exposes versioned endpoints; drf-spectacular generates OpenAPI. JWT access/refresh tokens are handled with Simple JWT and rotation enabled. Celery tasks use Redis and must be idempotent.

## Data and learning safety
PostgreSQL is the system of record. Course progress and assessment attempts should be auditable. The simulator is educational and must clearly distinguish simulated balances and orders from live trading. AI tutor integrations are provider adapters configured through environment variables; no provider credentials are included.

## Clients and operations
React + TypeScript (Vite) and Flutter consume the API. Docker Compose runs local API, web, PostgreSQL, Redis, and a Celery worker. Production deployments should use managed secrets, TLS, backups, migrations, health checks, and monitored task queues.
