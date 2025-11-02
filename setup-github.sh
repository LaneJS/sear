#!/bin/bash
# Sear POS System - GitHub Setup Script
# This script helps create the GitHub organization and repositories

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

GITHUB_ORG="sear-pos"

# Check if required tools are installed
if ! command -v git &> /dev/null; then
    echo -e "${RED}[ERROR]${NC} git is required but not installed. Please install git first."
    echo "Install with: sudo apt-get install git (Ubuntu/Debian) or brew install git (macOS)"
    exit 1
fi

if ! command -v jq &> /dev/null; then
    echo -e "${RED}[ERROR]${NC} jq is required but not installed. Please install jq first."
    echo "Install with: sudo apt-get install jq (Ubuntu/Debian) or brew install jq (macOS)"
    exit 1
fi

print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

echo "==================================="
echo "Sear POS System - GitHub Setup"
echo "==================================="
echo ""

# Check if gh CLI is installed
if ! command -v gh &> /dev/null; then
    print_error "GitHub CLI (gh) is not installed!"
    echo "Please install it from: https://cli.github.com/"
    exit 1
fi

# Check if authenticated
if ! gh auth status &> /dev/null; then
    print_error "Not authenticated with GitHub!"
    echo "Please run: gh auth login"
    exit 1
fi

# Validate repositories.json exists and is valid JSON
if [ ! -f "repositories.json" ]; then
    print_error "repositories.json not found!"
    exit 1
fi

if ! jq empty repositories.json 2>/dev/null; then
    print_error "repositories.json is not valid JSON!"
    exit 1
fi

print_status "This script will help you create:"
echo "  1. The GitHub organization (if needed)"
echo "  2. All repositories defined in repositories.json"
echo ""

read -p "Do you want to proceed? (y/N) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 0
fi

# Create the main repository first
print_status "Creating main repository..."
if gh repo create "${GITHUB_ORG}/sear" --public --description "Sear Restaurant POS System - Monorepo Manager" 2>/dev/null; then
    print_success "Created main repository"
else
    print_warning "Main repository might already exist or you don't have permissions"
fi

echo ""
print_status "Creating individual repositories..."
echo ""

# Create each repository - using direct jq iteration instead of base64 encoding
# This is more portable and avoids base64 compatibility issues between macOS and Linux
jq -c '.repositories[]' repositories.json | while read -r repo; do
    name=$(echo "$repo" | jq -r '.name')
    description=$(echo "$repo" | jq -r '.description')

    print_status "Creating ${GITHUB_ORG}/${name}..."
    if gh repo create "${GITHUB_ORG}/${name}" --public --description "$description" 2>/dev/null; then
        print_success "Created $name"
    else
        print_warning "Repository $name might already exist"
    fi
done

echo ""
print_success "GitHub setup complete!"
echo ""
print_status "Next steps:"
echo "  1. Add remote to this repository:"
echo "     git remote add origin https://github.com/${GITHUB_ORG}/sear.git"
echo "  2. Push this repository:"
echo "     git push -u origin main"
echo "  3. Sync and push all sub-repositories:"
echo "     ./sync-repos.sh"
echo "     ./push-all-repos.sh"