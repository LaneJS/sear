# Sear POS - Repositories Directory

This directory contains all the individual repositories that make up the Sear Restaurant POS System.

## Directory Structure

Each subdirectory represents one microservice, application, library, or infrastructure component of the Sear ecosystem. The complete list of repositories is defined in the parent `repositories.json` file.

## How It Works

This directory is managed by the parent repository's automation scripts:

- **`sync-repos.sh`** - Clones or updates all repositories from GitHub
- **`push-all-repos.sh`** - Pushes all local repositories to GitHub
- **`setup-github.sh`** - Creates repositories on GitHub for the first time

## Getting Started

1. From the parent directory, run:
   ```bash
   ./sync-repos.sh
   ```

2. This will populate this directory with all Sear repositories

3. Each repository will be structured as:
   ```
   repositories/
   ├── sear-api-gateway/
   ├── sear-api-orders/
   ├── sear-api-menu/
   └── ... (40+ repositories)
   ```

## Repository Categories

- **Core API Services** - Gateway, Orders, Menu, Payments, Auth (Phase 1)
- **Extended API Services** - Kitchen, Inventory, Customers, Analytics (Phase 2-3)
- **Event Services** - Event processing, saga orchestration, sync
- **Frontend Apps** - POS terminal, kitchen display, dashboards
- **Mobile Apps** - Customer, driver, manager, waiter apps
- **Infrastructure** - Kubernetes, Terraform, monitoring configs
- **Libraries** - Shared Java and JavaScript libraries
- **Tools** - CLI tools, migration utilities
- **Documentation** - Architecture docs, API docs, guides

## Development Workflow

1. **Work on individual services:**
   ```bash
   cd repositories/sear-api-gateway
   # Make changes, test, commit
   ```

2. **Commit changes within each repository:**
   ```bash
   git add .
   git commit -m "Your commit message"
   ```

3. **Push individual repository:**
   ```bash
   git push origin main
   ```

4. **Or push all repositories at once:**
   ```bash
   cd /home/user/sear
   ./push-all-repos.sh
   ```

## Important Notes

- **Do not commit repository contents to parent repo** - The `.gitignore` in the parent directory excludes all repository contents
- **Each repository is independent** - They have their own git history and can be managed separately
- **Maintain build status** - Every commit must compile and pass all tests
- **Follow TDD** - Write tests first, maintain 90%+ coverage

## Repository Status

For a complete list of all repositories, their descriptions, and development phases, see the `repositories.json` file in the parent directory.

---

**For more information, see the main README.md and CLAUDE_SESSION_GUIDE.md in the parent directory.**
