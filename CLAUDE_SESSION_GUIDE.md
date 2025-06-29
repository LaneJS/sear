# SEAR RESTAURANT POS SYSTEM - CLAUDE CODE SESSION GUIDE
## Master Development Context for All Services

---

## 🎯 EXECUTIVE SUMMARY

**Mission**: Build a modern, scalable restaurant POS system that competes with Toast, starting as a solo developer and scaling to enterprise level.

**Target Market**: Independent restaurants seeking affordable, feature-rich POS solutions with excellent support.

**Unique Value Proposition**:
- Affordable pricing (no hardware lock-in)
- Personal founder support
- Open integration platform
- Offline-first architecture
- AI-powered insights

**Timeline**: 6 months to revenue-generating MVP, 18 months to full platform

---

## 🏗️ SYSTEM ARCHITECTURE OVERVIEW

### Core Business Context
Toast's journey from failed payment app to $20B company teaches us:
- Restaurant-specific focus beats generic solutions
- Switching costs through payment processing lock-in
- Superior support and reliability are differentiators
- Open ecosystems beat closed platforms
- Offline capability is non-negotiable for restaurants

### Market Opportunity
- 23% of restaurant POS market still available
- Toast has become expensive for small restaurants
- Need for vertical-specific features (food trucks, ghost kitchens)
- AI-first architecture opportunity
- International market gaps

### System Architecture Principles
1. **Microservices Architecture**: Independent scaling and deployment
2. **Event-Driven Design**: All state changes emit events
3. **Offline-First**: POS must work without internet
4. **Security by Default**: JWT tokens, encryption, audit trails
5. **API Gateway as Single Entry Point**: Centralized routing, auth, monitoring

### Technology Stack
**Backend**:
- Language: Java 17+
- Framework: Spring Boot 3.2 + Spring Cloud
- Databases: PostgreSQL 15 (primary), Redis 7 (cache), TimescaleDB (analytics)
- Message Queue: RabbitMQ (start), Kafka (scale)
- API Gateway: Spring Cloud Gateway

**Frontend**:
- Framework: Angular 17+ with Nx monorepo
- State Management: NgRx
- UI Library: Angular Material + Custom components
- Offline: Service Workers + IndexedDB

**Infrastructure**:
- Container: Docker
- Orchestration: Docker Swarm (start), Kubernetes (scale)
- CI/CD: GitHub Actions
- Monitoring: Prometheus + Grafana, Jaeger tracing
- Cloud: AWS (multi-cloud ready)

---

## 🏢 COMPLETE SEAR ECOSYSTEM (64 REPOSITORIES)

### Core API Services (Phase 1 - MVP)
1. **sear-api-gateway** - Spring Cloud Gateway, main API entry point
2. **sear-api-orders** - Order management microservice
3. **sear-api-menu** - Menu and catalog management service
4. **sear-api-payments** - Payment processing service
5. **sear-api-auth** - Authentication & authorization service

### Extended API Services (Phase 2-3)
6. **sear-api-kitchen** - Kitchen display system (KDS) service
7. **sear-api-inventory** - Inventory management service
8. **sear-api-customers** - Customer management & loyalty service
9. **sear-api-employees** - Employee management service
10. **sear-api-analytics** - Reporting and analytics service
11. **sear-api-notifications** - Notification service (SMS, email, push)
12. **sear-api-delivery** - Delivery integration service
13. **sear-api-locations** - Multi-location management service
14. **sear-api-integration** - Third-party integrations service
15. **sear-api-files** - File storage service

### Event Services
16. **sear-events-processor** - Main event processing service
17. **sear-events-saga** - Saga orchestration service
18. **sear-events-sync** - Data synchronization service
19. **sear-events-audit** - Audit log processor

### Frontend Applications
20. **sear-web-pos** - Main POS terminal (Angular)
21. **sear-web-kitchen** - Kitchen display system (Angular)
22. **sear-web-dashboard** - Management dashboard (Angular)
23. **sear-web-kiosk** - Customer self-service kiosk (Angular)
24. **sear-web-online** - Online ordering website (Next.js)
25. **sear-web-portal** - Restaurant owner portal (Angular)

### Mobile Applications
26. **sear-mobile-customer** - Customer mobile app (React Native)
27. **sear-mobile-driver** - Delivery driver app (React Native)
28. **sear-mobile-manager** - Manager mobile app (React Native)
29. **sear-mobile-waiter** - Waiter/server app (React Native)

### Infrastructure
30. **sear-infra-kubernetes** - Kubernetes manifests and Helm charts
31. **sear-infra-terraform** - Terraform infrastructure as code
32. **sear-infra-ansible** - Ansible automation playbooks
33. **sear-infra-monitoring** - Monitoring and observability configs
34. **sear-infra-ci** - CI/CD pipeline definitions

### Configuration
35. **sear-config-server** - Spring Cloud Config Server
36. **sear-config-vault** - HashiCorp Vault configurations
37. **sear-config-environments** - Environment-specific configurations

### Java Libraries
38. **sear-lib-common** - Common Java utilities and base classes
39. **sear-lib-security** - Security utilities and filters
40. **sear-lib-events** - Event definitions and utilities
41. **sear-lib-data** - Database utilities and base entities
42. **sear-lib-payment** - Payment provider interfaces
43. **sear-lib-testing** - Test utilities and fixtures

### JavaScript Libraries
44. **sear-lib-ui-components** - Shared Angular components
45. **sear-lib-ui-styles** - Shared styles and design tokens
46. **sear-lib-ui-utils** - Frontend utilities
47. **sear-lib-api-client** - TypeScript API client
48. **sear-lib-offline** - Offline sync utilities
49. **sear-lib-models** - Shared TypeScript models

### Development Tools
50. **sear-mcp-codegen** - Code generation MCP server
51. **sear-mcp-database** - Database management MCP server
52. **sear-mcp-testing** - Test generation MCP server
53. **sear-mcp-deployment** - Deployment automation MCP server
54. **sear-tools-cli** - CLI tools for developers
55. **sear-tools-migrator** - Database migration tools

### Documentation
56. **sear-docs** - Main documentation site
57. **sear-docs-api** - API documentation
58. **sear-docs-architecture** - Architecture decision records

### Testing
59. **sear-test-e2e** - End-to-end test suites
60. **sear-test-load** - Load testing scenarios
61. **sear-test-integration** - Integration test suites

### Special Purpose
62. **sear-proto** - Protocol buffer definitions
63. **sear-schemas** - JSON Schema definitions
64. **sear-ml-recommendations** - ML recommendation engine

### Development Priority Matrix
**Immediate Priority (Weeks 1-4)**: API Gateway, Orders, Menu, Auth, Payments
**High Priority (Months 2-3)**: Kitchen, Customers, POS Web App
**Medium Priority (Months 4-6)**: Analytics, Inventory, Mobile Apps
**Advanced Features (Months 7+)**: ML Recommendations, Advanced Integrations

---

## 🛠️ DEVELOPMENT METHODOLOGY

### Development Approach
1. **TDD (Test-Driven Development)**: Write tests first, achieve 90%+ coverage
2. **Mock-First Integration**: Build with comprehensive mocks, replace with real services
3. **Event-Driven from Day One**: All state changes emit events for easy service extraction
4. **Security First**: Implement authentication, authorization, and audit logging immediately
5. **Performance Focused**: Sub-200ms P99 response times, offline capability

### Code Quality Standards
- **Test Coverage**: Minimum 90% for all components
- **Performance**: P99 response time < 200ms under normal load
- **Security**: Zero critical vulnerabilities before production
- **Documentation**: OpenAPI 3.0 specs, architecture decision records
- **Code Review**: All changes require review and automated quality gates

### Development Phases
**Phase 1: Foundation & MVP (Months 1-3)**
- Core services: Orders, Menu, Payments, Auth, Gateway
- Basic POS functionality
- Payment processing
- Authentication & security

**Phase 2: Operations & Scale (Months 4-6)**
- Kitchen operations (KDS)
- Customer management
- Inventory tracking
- Advanced analytics

**Phase 3: Enterprise Features (Months 7-12)**
- Multi-location support
- Third-party integrations
- Mobile applications
- AI-powered insights

---

## 📋 SESSION WORKFLOW & EXPECTATIONS

### Pre-Session Setup
1. **Read Repository SERVICE.md**: Each repo has comprehensive service specification
2. **Check Current Branch**: Always work on feature branches
3. **Review Todo List**: Use TodoWrite/TodoRead for task management
4. **Understand Dependencies**: Know which services this one integrates with

### Development Standards
**Code Organization**:
```
src/main/java/com/sear/{service}/
├── api/                # REST controllers, DTOs, validators
├── core/               # Domain models, services, repositories
├── infrastructure/     # External integrations, messaging
├── integration/        # Service clients, adapters
└── config/             # Configuration classes
```

**Testing Structure**:
```
src/test/java/
├── unit/               # Unit tests (90% coverage target)
├── integration/        # Integration tests with TestContainers
└── e2e/                # End-to-end tests with real scenarios
```

### Required Implementations
**Every Service Must Have**:
- Health check endpoints (`/health`, `/ready`)
- Metrics exposure (Prometheus format)
- Structured logging with correlation IDs
- JWT token validation
- Event publishing capabilities
- OpenAPI 3.0 documentation
- Docker configuration
- Kubernetes manifests

**Security Requirements**:
- Never log sensitive data (PCI/PII)
- All external calls must have timeouts
- Input validation on all endpoints
- Rate limiting where appropriate
- Audit logging for all state changes

**Performance Requirements**:
- Database queries < 50ms (P99)
- API responses < 200ms (P99)
- Cache hit rates > 90% where applicable
- Graceful degradation on failures
- Circuit breakers for external calls

### Testing Approach
1. **Unit Tests**: Test business logic in isolation
2. **Integration Tests**: Test with real databases using TestContainers
3. **Contract Tests**: Verify API contracts between services
4. **E2E Tests**: Test complete user journeys
5. **Performance Tests**: Validate SLA requirements
6. **Security Tests**: Automated vulnerability scanning

### Puppeteer E2E Testing
- Use Puppeteer for browser-based testing
- Test complete user workflows
- Validate real-time features (WebSockets)
- Performance testing under load
- Visual regression testing
- Cross-browser compatibility

---

## 🎯 SUCCESS METRICS & QUALITY GATES

### Technical KPIs
- **API response time**: < 200ms (p95)
- **System uptime**: > 99.9%
- **Deploy frequency**: > 1/day
- **Test coverage**: > 90%
- **Mean time to recovery**: < 30 minutes
- **Database query time**: < 50ms (p99)
- **Cache hit rate**: > 90%

### Business KPIs
- **Customer acquisition cost**: < $200
- **Monthly recurring revenue growth**: > 20%
- **Churn rate**: < 5%
- **Customer lifetime value**: > $3,000
- **Net promoter score**: > 50

### MVP Success Criteria (Month 3)
- 5 restaurants using system daily
- Processing 100+ orders/day
- Zero critical bugs in production
- <2 second page load times
- Successful offline operation for 24 hours

---

## 🔧 INTEGRATION PATTERNS

### Event-Driven Architecture
**Published Events Format**:
```json
{
  "eventId": "uuid",
  "eventType": "OrderCreated",
  "aggregateId": "order-uuid", 
  "timestamp": "2024-01-20T10:30:00Z",
  "version": 1,
  "payload": { ... },
  "metadata": {
    "userId": "user-uuid",
    "correlationId": "correlation-uuid"
  }
}
```

**Common Event Types**:
- Entity lifecycle: Created, Updated, Deleted
- Business events: OrderSubmitted, PaymentProcessed
- System events: ServiceStarted, HealthCheckFailed

### API Standards
**URL Patterns**:
```
GET    /api/v1/{resource}           # List resources
POST   /api/v1/{resource}           # Create resource  
GET    /api/v1/{resource}/{id}      # Get resource
PUT    /api/v1/{resource}/{id}      # Update resource
DELETE /api/v1/{resource}/{id}      # Delete resource
```

**Response Format**:
```json
{
  "data": { ... },
  "meta": {
    "timestamp": "2024-01-20T10:30:00Z",
    "version": "1.0"
  },
  "errors": []
}
```

### Service Communication
- **Synchronous**: REST/gRPC for real-time operations
- **Asynchronous**: Events for background tasks
- **Circuit Breakers**: Prevent cascade failures
- **Retries**: Exponential backoff with jitter
- **Timeouts**: All external calls must timeout

---

## 🚀 DEPLOYMENT & OPERATIONS

### Container Requirements
```dockerfile
# Multi-stage build for optimization
# Non-root user for security
# Health check endpoint
# Proper signal handling
# Environment-based configuration
```

### Kubernetes Requirements
```yaml
# Resource limits and requests
# Liveness and readiness probes
# ConfigMaps for configuration
# Secrets for sensitive data
# Service mesh ready
```

### Monitoring Requirements
- **Metrics**: Prometheus format with custom business metrics
- **Logging**: Structured JSON logs with correlation IDs
- **Tracing**: Jaeger-compatible distributed tracing
- **Alerts**: Based on SLA violations and business metrics
- **Dashboards**: Grafana dashboards for ops and business teams

---

## 💡 DEVELOPMENT SESSION EXPECTATIONS

### What Claude Should Do
1. **Follow TDD**: Write tests first, then implementation
2. **Use TodoWrite/TodoRead**: Track progress with todo lists
3. **Think Security First**: Consider security implications of every decision
4. **Optimize for Performance**: Always consider response times and scalability
5. **Document Decisions**: Add comments and documentation for complex logic
6. **Test Thoroughly**: Unit, integration, and E2E testing
7. **Follow Patterns**: Use established patterns from this guide
8. **🚨 CRITICAL: ALWAYS MAINTAIN BUILD STATUS**: Every commit MUST compile and pass all tests

### Build & Test Requirements (NON-NEGOTIABLE)
- **NEVER commit broken code**: Every single commit must compile successfully
- **ALL tests must pass**: Zero tolerance for failing tests in any commit
- **Run `mvn clean test` before every commit**: Verify everything works
- **Fix build issues immediately**: If something breaks, stop everything and fix it
- **Build-first mentality**: The ability to build and test is more important than new features

### What Claude Should NOT Do
- Never hardcode secrets or sensitive data
- Don't skip testing for "speed"
- Avoid generic error messages that leak system information
- Don't implement features without understanding business context
- Never commit code that doesn't pass quality gates
- **🚨 NEVER commit non-compiling code**: This breaks the entire development workflow

### Session Success Criteria
- **🚨 BUILD STATUS**: Project compiles successfully with `mvn clean test`
- All new code has tests with 90%+ coverage
- No security vulnerabilities introduced
- Performance requirements met
- Documentation updated
- Todo list reflects accurate progress
- Code follows established patterns and standards

---

## 🔍 TROUBLESHOOTING & COMMON PATTERNS

### Common Issues & Solutions
1. **Service Discovery**: Use proper health checks and graceful shutdown
2. **Database Connections**: Implement connection pooling and monitoring
3. **Event Ordering**: Use proper message ordering and idempotency
4. **Cache Invalidation**: Implement proper cache invalidation strategies
5. **Circuit Breakers**: Configure appropriate thresholds and fallbacks

### Emergency Procedures
1. **Service Down**: Check health endpoints, logs, and dependencies
2. **Performance Issues**: Check database queries, cache hit rates, external calls
3. **Security Incidents**: Follow audit trail, check authentication logs
4. **Data Consistency**: Use event sourcing for audit trail and recovery

---

**Remember**: This is a production system that restaurants will depend on for their daily operations. Every decision should consider reliability, security, and performance. The goal is not just to build features, but to build a system that restaurant owners can trust with their business.

**Success Vision (18 Months)**:
- 500+ restaurants using Sear daily
- $2M+ ARR growing 20% monthly  
- 10-person distributed team
- Industry recognition as Toast alternative
- Acquisition offers (but we're just getting started!)

---

*"The best time to plant a tree was 20 years ago. The second best time is now."*

**Let's build Sear! 🔥**