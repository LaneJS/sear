# Sear Restaurant POS System - Monorepo Manager

This is the parent repository for the Sear Restaurant POS System, a modern, scalable restaurant management platform designed to compete with industry leaders like Toast.

## 🎯 Project Overview

Sear is a comprehensive restaurant POS system built with:
- **Backend**: Java 17+ with Spring Boot microservices
- **Frontend**: Angular 17+ for web applications
- **Mobile**: React Native for mobile apps
- **Infrastructure**: Kubernetes, Docker, and cloud-native architecture

## 📁 Repository Structure

This parent repository manages 40+ individual repositories organized by category:

- **Core API Services** (Phase 1): Gateway, Orders, Menu, Payments, Auth
- **Extended API Services** (Phase 2-3): Kitchen, Inventory, Customers, Analytics, etc.
- **Event Services**: Event processing, saga orchestration, synchronization
- **Frontend Applications**: POS terminal, kitchen display, dashboards
- **Mobile Applications**: Customer, driver, manager, waiter apps
- **Infrastructure**: Kubernetes configs, Terraform, monitoring
- **Libraries**: Shared Java/JavaScript libraries
- **Tools**: CLI tools, migration utilities
- **Documentation**: Architecture, API docs, guides

## 🚀 Getting Started

### Prerequisites
- Git
- Node.js 18+
- Java 17+
- Docker & Docker Compose
- jq (for JSON parsing in scripts)

### Initial Setup

1. **Clone this repository**
   ```bash
   git clone https://github.com/sear-pos/sear.git
   cd sear
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Sync all repositories**
   ```bash
   ./sync-repos.sh
   ```

   This will clone all existing repositories and create local ones for repositories not yet on GitHub.

### Repository Management

#### Sync All Repositories
Pull latest changes from all repositories:
```bash
./sync-repos.sh
```

#### Push All Repositories
Push all local repositories to GitHub:
```bash
./push-all-repos.sh
```

#### Create GitHub Repositories
To create all repositories on GitHub (requires GitHub CLI):
```bash
# Install GitHub CLI if not already installed
# Then authenticate: gh auth login

# Create all repositories
jq -r '.repositories[] | "gh repo create sear-pos/\(.name) --public --description \"\(.description)\""' repositories.json | bash
```

## 📋 Development Workflow

1. **Read the Guides**
   - `CLAUDE.md` - Current session instructions
   - `CLAUDE_SESSION_GUIDE.md` - Comprehensive development guide

2. **Work on Individual Services**
   ```bash
   cd repositories/sear-api-gateway
   # Make changes, test, commit
   ```

3. **Maintain Build Status**
   - Every commit MUST compile successfully
   - All tests must pass before committing
   - Run `mvn clean test` before every commit

## 🏗️ Project Phases

### Phase 1: Foundation & MVP (Months 1-3)
- Core services: Gateway, Orders, Menu, Payments, Auth
- Basic POS functionality
- Authentication & security

### Phase 2: Operations & Scale (Months 4-6)
- Kitchen operations (KDS)
- Customer management
- Inventory tracking
- Advanced analytics

### Phase 3: Enterprise Features (Months 7-12)
- Multi-location support
- Third-party integrations
- Mobile applications
- AI-powered insights

## 📊 Repository Status

See `repositories.json` for the complete list of repositories, their descriptions, and development phases.

## 🛠️ Development Standards

- **Architecture**: Microservices with Spring Cloud
- **Testing**: TDD with 90%+ coverage requirement
- **Security**: JWT authentication, encryption, audit trails
- **Performance**: Sub-200ms P99 response times
- **Documentation**: OpenAPI 3.0 specs, ADRs

## 🤝 Contributing

This is currently a solo developer project with plans to scale to a distributed team. All repositories follow strict quality standards:

- Build must always pass
- 90%+ test coverage
- Security-first approach
- Performance optimization
- Comprehensive documentation

## 📄 License

Copyright (c) 2024 Sear POS. All rights reserved.

## 🔗 Links

- Organization: [github.com/sear-pos](https://github.com/sear-pos)
- Documentation: See individual repository README files
- Architecture: See `sear-docs-architecture` repository

---

**Vision**: Build a modern, affordable restaurant POS system that empowers independent restaurants with enterprise-grade features and exceptional support.