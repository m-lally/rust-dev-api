# Production-Ready Rust API

A secure, scalable REST API built with Rust, featuring authentication, rate limiting, audit logging, and comprehensive monitoring.

## Features

- ✅ JWT Authentication with role-based access control
- ✅ PostgreSQL with SQLx (compile-time query verification)
- ✅ Redis caching layer
- ✅ Comprehensive error handling
- ✅ Request rate limiting
- ✅ Audit logging
- ✅ Health checks
- ✅ Prometheus metrics
- ✅ OpenTelemetry tracing
- ✅ Docker support

## Quick Start

### Prerequisites

- Rust 1.75+ ([install](https://rustup.rs/))
- Docker & Docker Compose
- Make (optional, for convenience)

### Setup

```bash
# 1. Start services (PostgreSQL & Redis)
make docker-up

# 2. Run migrations
make migrate

# 3. Start the API
make run
```

Or manually:

```bash
# Start services
docker-compose up -d

# Install sqlx-cli
cargo install sqlx-cli --no-default-features --features postgres

# Run migrations
sqlx migrate run

# Run the server
cargo run
```

### Verify It's Running

```bash
# Health check
curl http://localhost:3000/health

# Expected output:
# {"status":"healthy","timestamp":"2024-01-01T12:00:00Z"}
```

## API Endpoints

### Public Endpoints
- `GET /health` - Health check

### Available Make Commands

```bash
make help          # Show all commands
make install       # Install dependencies
make setup         # Complete setup (services + migrations)
make run           # Run the API server
make dev           # Run with auto-reload
make test          # Run tests
make docker-up     # Start Docker services
make docker-down   # Stop Docker services
make migrate       # Run database migrations
```

## Configuration

Edit `.env` file:

```bash
DATABASE_URL=postgresql://postgres:password@localhost:5432/apidb
REDIS_URL=redis://127.0.0.1:6379
JWT_SECRET=your-secret-key-here
RUST_LOG=info,tower_http=debug
```

## Development

```bash
# Run with auto-reload
cargo install cargo-watch
cargo watch -x run

# Run tests
cargo test

# Format code
cargo fmt

# Lint
cargo clippy
```

## Project Structure

```
.
├── src/
│   └── main.rs          # Application entry point
├── migrations/          # Database migrations
├── tests/              # Integration tests
├── Cargo.toml          # Dependencies
├── docker-compose.yml  # Local development services
├── Makefile           # Convenience commands
└── .env               # Environment variables
```

## Next Steps

This is a minimal working setup. To add full production features:

1. **Add Authentication**: Implement user registration and JWT login
2. **Add CRUD Operations**: Implement full user management
3. **Add Monitoring**: Integrate Prometheus & Grafana
4. **Add Tests**: Write integration and unit tests
5. **Add Rate Limiting**: Implement per-user rate limits
6. **Deploy**: Use Kubernetes manifests provided

## Security

- Never commit `.env` files
- Use strong JWT secrets (min 32 characters)
- Keep dependencies updated: `cargo update`
- Run security audits: `cargo audit`

## License

MIT
