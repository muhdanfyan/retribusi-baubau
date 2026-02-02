#!/bin/bash

# Retribusi Bau-Bau - Quick Kanban Setup Script
# This script sets up labels across all 4 repositories

echo "🚀 Setting up Kanban workflow for Retribusi Bau-Bau..."
echo ""

REPOS=(
    "muhdanfyan/retribusi-api"
    "muhdanfyan/retribusi-admin"
    "muhdanfyan/retribusi-petugas"
    "muhdanfyan/retribusi-mobile"
)

echo "📦 Repositories to configure:"
for repo in "${REPOS[@]}"; do
    echo "  - $repo"
done
echo ""

# Function to create labels for a repository
setup_labels() {
    local repo=$1
    echo "🏷️  Setting up labels for $repo..."
    
    # Priority Labels
    gh label create "priority:critical" --color "d73a4a" --description "🔴 Critical priority" -R "$repo" 2>/dev/null || echo "  ↳ priority:critical already exists"
    gh label create "priority:high" --color "ff9800" --description "🔥 High priority" -R "$repo" 2>/dev/null || echo "  ↳ priority:high already exists"
    gh label create "priority:medium" --color "ffc107" --description "🟡 Medium priority" -R "$repo" 2>/dev/null || echo "  ↳ priority:medium already exists"
    gh label create "priority:low" --color "4caf50" --description "🟢 Low priority" -R "$repo" 2>/dev/null || echo "  ↳ priority:low already exists"
    
    # Type Labels
    gh label create "type:bug" --color "d73a4a" --description "🐛 Bug fix" -R "$repo" 2>/dev/null || echo "  ↳ type:bug already exists"
    gh label create "type:feature" --color "0e8a16" --description "✨ New feature" -R "$repo" 2>/dev/null || echo "  ↳ type:feature already exists"
    gh label create "type:enhancement" --color "a2eeef" --description "🔧 Enhancement" -R "$repo" 2>/dev/null || echo "  ↳ type:enhancement already exists"
    gh label create "type:documentation" --color "0075ca" --description "📝 Documentation" -R "$repo" 2>/dev/null || echo "  ↳ type:documentation already exists"
    gh label create "type:refactor" --color "fbca04" --description "♻️ Code refactoring" -R "$repo" 2>/dev/null || echo "  ↳ type:refactor already exists"
    
    # Status Labels  
    gh label create "status:blocked" --color "b60205" --description "🚫 Blocked" -R "$repo" 2>/dev/null || echo "  ↳ status:blocked already exists"
    gh label create "status:ready" --color "0e8a16" --description "✅ Ready to work" -R "$repo" 2>/dev/null || echo "  ↳ status:ready already exists"
    gh label create "status:wip" --color "fbca04" --description "🔄 Work in progress" -R "$repo" 2>/dev/null || echo "  ↳ status:wip already exists"
    
    echo "  ✅ Labels setup completed for $repo"
    echo ""
}

# Setup labels for all repositories
for repo in "${REPOS[@]}"; do
    setup_labels "$repo"
done

echo "✅ All repositories configured!"
echo ""
echo "📊 Next steps:"
echo "  1. Create GitHub Project: https://github.com/muhdanfyan?tab=projects"
echo "  2. Link all 4 repositories to the project"
echo "  3. Create your first sprint milestone"
echo "  4. Start creating issues!"
echo ""
echo "📖 See KANBAN_WORKFLOW.md for detailed guide"
