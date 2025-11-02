#!/bin/bash
# Sear POS System - Repository Synchronization Script
# This script clones or updates all repositories defined in repositories.json

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
GITHUB_ORG="sear-pos"
BASE_URL="https://github.com/${GITHUB_ORG}"
REPOS_DIR="repositories"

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

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Create repositories directory if it doesn't exist
if [ ! -d "$REPOS_DIR" ]; then
    print_status "Creating repositories directory..."
    mkdir -p "$REPOS_DIR"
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

# Parse repositories.json and extract repository names
print_status "Reading repository list from repositories.json..."
REPOS=$(jq -r '.repositories[].name' repositories.json)

if [ -z "$REPOS" ]; then
    print_error "No repositories found in repositories.json"
    exit 1
fi

# Count total repositories
TOTAL=$(echo "$REPOS" | wc -l)
CURRENT=0

print_status "Found $TOTAL repositories to synchronize"
echo ""

# Clone or update each repository
for REPO in $REPOS; do
    CURRENT=$((CURRENT + 1))
    REPO_PATH="$REPOS_DIR/$REPO"
    
    echo -e "${BLUE}[$CURRENT/$TOTAL]${NC} Processing $REPO..."
    
    if [ -d "$REPO_PATH/.git" ]; then
        # Repository exists, pull latest changes
        print_status "Updating existing repository..."
        cd "$REPO_PATH"

        # Check if repository has commits
        if git rev-parse HEAD &>/dev/null; then
            # Check for uncommitted changes
            if ! git diff-index --quiet HEAD -- 2>/dev/null; then
                print_warning "Uncommitted changes in $REPO, skipping update"
                cd ../..
                continue
            fi

            # Check for untracked files
            if [ -n "$(git status --porcelain)" ]; then
                print_warning "Untracked files in $REPO, skipping update"
                cd ../..
                continue
            fi
        else
            print_warning "No commits in $REPO yet, skipping update"
            cd ../..
            continue
        fi

        # Pull latest changes
        git pull origin main 2>/dev/null || git pull origin master 2>/dev/null || {
            print_warning "Could not pull from remote (repository might not exist on GitHub yet)"
        }
        cd ../..
        print_success "Updated $REPO"
    else
        # Repository doesn't exist, try to clone it
        print_status "Repository not found locally, attempting to clone..."
        
        # Try to clone from GitHub
        if git clone "${BASE_URL}/${REPO}.git" "$REPO_PATH" 2>/dev/null; then
            print_success "Cloned $REPO"
        else
            # If clone fails, create local repository
            print_warning "Remote repository not found, creating local repository..."
            mkdir -p "$REPO_PATH"
            cd "$REPO_PATH"
            git init
            git branch -m main
            
            # Create initial README
            echo "# $REPO" > README.md
            echo "" >> README.md
            echo "Part of the Sear Restaurant POS System" >> README.md
            
            # Check if SERVICE.md exists (it should from our setup)
            if [ ! -f "SERVICE.md" ]; then
                echo "" >> README.md
                echo "## Description" >> README.md
                echo "" >> README.md
                echo "This repository is part of the Sear POS ecosystem." >> README.md
            fi
            
            git add .
            git commit -m "Initial commit" 2>/dev/null || true
            cd ../..
            print_success "Created local repository for $REPO"
        fi
    fi
    echo ""
done

print_success "Repository synchronization complete!"
echo ""
print_status "Summary:"
echo "  - Total repositories: $TOTAL"
echo "  - Repositories directory: $REPOS_DIR/"
echo ""
print_status "To push all repositories to GitHub:"
echo "  Run: ./push-all-repos.sh"