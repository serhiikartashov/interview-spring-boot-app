# Hotel Booking System

## Domain

The application represents a **small hotel room booking system**.

- Total rooms: **30**
- Room types:
    - **DOUBLE** — 10 rooms, **$30/day**
    - **TWIN** — 10 rooms, **$10/day**
    - **LUXURY** — 10 rooms, **$50/day**
- **Prices are fixed** and never change
- **Booking dates do not matter**
    - No check-in / check-out logic
    - No date overlap checks
- A room can be **booked only once at a time**
- Keep business logic intentionally simple

---

## Technology Stack (STRICT)

- **Java 21**
- **Spring Boot**
- **Spring Web (REST)**
- **Spring Data JPA**
- **PostgreSQL**
- **Gradle**

---

## Required Functional Features

1. REST API:
    - List all room types with price and total count
    - List rooms (optional filtering by type or availability)
    - Create a booking (assign a specific room)
    - Cancel a booking
    - List all bookings
2. Validation:
    - Required fields
    - Prevent booking an already booked room
3. Meaningful HTTP responses:
    - `200 OK`
    - `201 Created`
    - `400 Bad Request`
    - `404 Not Found`
    - `409 Conflict`
4. Clear separation of layers:
    - Controller
    - Service
    - Repository

---

## Data Model (Recommended)

Describe entities and relationships:

- **Room**
- **RoomType** (enum or lookup table)
- **Booking**

Include:
- Primary keys
- Foreign keys
- Unique constraints (e.g. one active booking per room)

---

## Testing (Optional)

- Unit tests for the service layer
- At least one integration test
    - Testcontainers is optional but preferred

---

## Docker & Docker Compose (MANDATORY)

Generate **fully working Docker and Docker Compose configuration** using **YAML**.

### 1. PostgreSQL Container
- Official PostgreSQL image
- Configuration via environment variables
- Exposed port
- Persistent named volume
- Healthcheck

### 2. Spring Boot Application Container
- **Java 21 base image**
- Multi-stage Dockerfile preferred
- Application packaged as a JAR
- Spring Data datasource configured via environment variables
- Expose application port
- Actuator-based healthcheck

### 3. `docker-compose.yml`
- Single compose file
- Services:
    - `db` (PostgreSQL)
    - `app` (Spring Boot)
- `depends_on` with healthcheck condition (if supported)
- Shared Docker network
- Example commands:
  ```bash
  docker compose up --build
  docker compose down -v
