#!/bin/bash
# Sear POS System - Push All Repositories Script
# This script pushes all repositories to GitHub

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

print_status "Found $TOTAL repositories to push"
echo ""

# Push each repository
for REPO in $REPOS; do
    CURRENT=$((CURRENT + 1))
    REPO_PATH="$REPOS_DIR/$REPO"
    
    echo -e "${BLUE}[$CURRENT/$TOTAL]${NC} Processing $REPO..."
    
    if [ ! -d "$REPO_PATH/.git" ]; then
        print_warning "Repository $REPO not found locally, skipping..."
        continue
    fi
    
    cd "$REPO_PATH"
    
    # Check if remote origin exists
    if ! git remote get-url origin &>/dev/null; then
        print_status "Adding remote origin..."
        git remote add origin "${BASE_URL}/${REPO}.git"
    fi
    
    # Check for commits
    if ! git rev-parse HEAD &>/dev/null; then
        print_warning "No commits in $REPO, skipping..."
        cd ../..
        continue
    fi
    
    # Check current branch
    BRANCH=$(git branch --show-current)
    if [ -z "$BRANCH" ]; then
        print_warning "No branch detected in $REPO, skipping..."
        cd ../..
        continue
    fi
    
    # Push to remote
    print_status "Pushing $REPO to origin/$BRANCH..."
    if git push -u origin "$BRANCH" 2>/dev/null; then
        print_success "Pushed $REPO"
    else
        print_warning "Could not push $REPO (repository might not exist on GitHub)"
        print_status "To create the repository on GitHub:"
        echo "  gh repo create ${GITHUB_ORG}/${REPO} --public --description \"$(jq -r --arg name "$REPO" '.repositories[] | select(.name == $name) | .description' ../../repositories.json)\""
    fi
    
    cd ../..
    echo ""
done

print_success "Push operation complete!"