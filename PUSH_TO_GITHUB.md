# How to Push This Project to GitHub

Your project is ready and committed locally! Now you need to push it to GitHub.

## Your Repository
```
https://github.com/nghianguyen7171/TeX_Locally.git
```

## Option 1: Using SSH (Recommended)

### Step 1: Check if you have SSH keys
```bash
ls -la ~/.ssh/id_*.pub
```

### Step 2: If you don't have SSH keys, create them
```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
# Press Enter to accept default file location
# (Optional) Enter a passphrase
```

### Step 3: Add SSH key to GitHub
```bash
# Copy your public key
cat ~/.ssh/id_ed25519.pub
```

1. Go to https://github.com/settings/keys
2. Click "New SSH key"
3. Paste your public key
4. Click "Add SSH key"

### Step 4: Switch remote to SSH and push
```bash
git remote set-url origin git@github.com:nghianguyen7171/TeX_Locally.git
git push -u origin main
```

## Option 2: Using Personal Access Token

### Step 1: Create a Personal Access Token
1. Go to https://github.com/settings/tokens
2. Click "Generate new token" → "Generate new token (classic)"
3. Give it a name like "LaTeX Project"
4. Select scopes: `repo` (full control)
5. Click "Generate token"
6. **Copy the token immediately** (you won't see it again!)

### Step 2: Push with token
```bash
# When prompted for password, paste your token
git push -u origin main
```

Username: `nghianguyen7171`
Password: (paste your personal access token)

## Option 3: Quick Push Script

I've created a helper script for you. You can use it by running:

```bash
./push_to_github.sh
```

This script will guide you through the authentication process.

## What Was Committed

Your project includes:
- ✅ main.tex - Complete LaTeX document
- ✅ sections/ - Example sections
- ✅ images/ - Placeholder image
- ✅ references.bib - Bibliography
- ✅ .vscode/ - LaTeX Workshop configuration
- ✅ README.md, QUICK_START.md, GLOBAL_SETTINGS_GUIDE.md
- ✅ .gitignore, .latexmkrc - Configuration files
- ✅ build artifacts properly excluded (no .aux, .log, .pdf files)

## Verify Before Pushing

Check what will be pushed:
```bash
git log --oneline
git remote -v
```

## After Pushing Successfully

Visit your repository:
```
https://github.com/nghianguyen7171/TeX_Locally
```

You can share this URL with others to clone your LaTeX project!

## Troubleshooting

### If push fails with authentication error:
1. Make sure you have access to the repository
2. Verify your GitHub credentials
3. Try using SSH instead of HTTPS

### If "repository not found" error:
1. Verify the repository exists at https://github.com/nghianguyen7171/TeX_Locally
2. Check you have write access
3. Try creating the repository on GitHub first if it doesn't exist

## Clone Repository (for others)

Anyone can clone your project with:
```bash
git clone https://github.com/nghianguyen7171/TeX_Locally.git
cd TeX_Locally
```

They'll need:
- LaTeX distribution installed
- LaTeX Workshop extension in Cursor/VS Code
- Or use the global settings guide for Cursor AI

