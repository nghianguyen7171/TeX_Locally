#!/bin/bash

echo "===================================="
echo "  Push LaTeX Project to GitHub"
echo "===================================="
echo ""

# Check if git remote is configured
REMOTE_URL=$(git remote get-url origin 2>/dev/null)

if [ -z "$REMOTE_URL" ]; then
    echo "❌ No remote configured. Setting up remote..."
    git remote add origin https://github.com/nghianguyen7171/TeX_Locally.git
    REMOTE_URL=$(git remote get-url origin)
    echo "✅ Remote configured"
fi

echo "Remote URL: $REMOTE_URL"
echo ""

# Check current branch
CURRENT_BRANCH=$(git branch --show-current)
echo "Current branch: $CURRENT_BRANCH"
echo ""

# Check if there are commits
if ! git rev-parse --verify HEAD >/dev/null 2>&1; then
    echo "⚠️  No commits found. Please commit your changes first."
    exit 1
fi

echo "📊 Repository Status:"
echo "===================="
git status -sb
echo ""

# Check if SSH is working
echo "🔍 Testing SSH connection to GitHub..."
ssh -T git@github.com 2>&1 | grep -q "successfully authenticated"
SSH_WORKING=$?

if [ $SSH_WORKING -eq 0 ]; then
    echo "✅ SSH authentication is working!"
    echo "Switching to SSH..."
    git remote set-url origin git@github.com:nghianguyen7171/TeX_Locally.git
    echo ""
    echo "🚀 Pushing to GitHub..."
    git push -u origin $CURRENT_BRANCH
    EXIT_CODE=$?
else
    echo "⚠️  SSH not configured. Will try HTTPS with personal access token."
    echo ""
    echo "You'll need to:"
    echo "1. Go to https://github.com/settings/tokens"
    echo "2. Generate a new token with 'repo' scope"
    echo "3. Use it as your password when prompted"
    echo ""
    read -p "Press Enter to continue with push..."
    echo ""
    echo "🚀 Pushing to GitHub..."
    git push -u origin $CURRENT_BRANCH
    EXIT_CODE=$?
fi

echo ""
if [ $EXIT_CODE -eq 0 ]; then
    echo "✅ Successfully pushed to GitHub!"
    echo ""
    echo "View your repository at:"
    echo "https://github.com/nghianguyen7171/TeX_Locally"
else
    echo "❌ Push failed!"
    echo ""
    echo "Troubleshooting:"
    echo "1. Make sure you have push access to the repository"
    echo "2. Try setting up SSH: https://docs.github.com/en/authentication/connecting-to-github-with-ssh"
    echo "3. Or use a personal access token: https://github.com/settings/tokens"
    echo ""
    echo "See PUSH_TO_GITHUB.md for detailed instructions"
fi

