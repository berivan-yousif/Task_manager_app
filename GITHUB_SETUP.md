# GitHub Repository Setup Guide

## Steps to Push to GitHub

### 1. Create a Repository on GitHub
1. Go to [github.com](https://github.com) and log in
2. Click the **+** icon → **New repository**
3. Repository name: `flutter-task-manager` (or your preferred name)
4. Description: "A Flutter task management app with GetX state management"
5. Choose **Public** or **Private**
6. Do NOT initialize with README (we have one)
7. Click **Create repository**

### 2. Initialize Git Locally

If Git is installed, run these commands in the project directory:

```bash
cd c:\Users\Administrator\Desktop\assigment_2\assigment2

# Initialize Git repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Flutter Task Manager with GetX"

# Add remote repository (replace USERNAME and REPO-NAME)
git remote add origin https://github.com/USERNAME/REPO-NAME.git

# Push to GitHub (main branch)
git branch -M main
git push -u origin main
```

### 3. If Git is Not Installed

You can use GitHub Desktop or upload manually:

**GitHub Desktop:**
1. Download from [desktop.github.com](https://desktop.github.com)
2. Install and sign in with GitHub account
3. Click "Add" → "Add Existing Repository"
4. Navigate to your project folder
5. Click "Publish repository"

**Manual Upload:**
1. Go to your GitHub repository
2. Click "Add file" → "Upload files"
3. Select all files from the project directory
4. Commit with message: "Initial commit: Flutter Task Manager"

## .gitignore Status

The project includes a comprehensive `.gitignore` file that excludes:
- Build artifacts
- IDE configuration files
- Flutter generated files
- OS-specific files
- Dependency cache

## GitHub Workflow for Future Updates

```bash
# Make changes to your code

# Stage changes
git add .

# Commit with descriptive message
git commit -m "Feature: Add due dates to tasks"

# Push to GitHub
git push origin main
```

## Useful GitHub Features

### Issues
Track bugs and feature requests:
- Click "Issues" → "New Issue"
- Label and assign to track work

### Projects
Organize tasks:
- Click "Projects" → "New Project"
- Create columns for Backlog, In Progress, Done

### Discussions
Community engagement:
- Click "Discussions" to enable
- Share ideas and get feedback

## Repository Structure on GitHub

After pushing, your repository will contain:
```
flutter-task-manager/
├── lib/
├── android/
├── ios/
├── web/
├── windows/
├── linux/
├── macos/
├── pubspec.yaml
├── pubspec.lock
├── README.md
├── README_DETAILED.md
├── .gitignore
└── ...
```

## Updating from Remote

If you have changes on GitHub and need to pull locally:

```bash
git pull origin main
```

## Cloning Your Repository

To clone on another machine:

```bash
git clone https://github.com/USERNAME/flutter-task-manager.git
cd flutter-task-manager
flutter pub get
flutter run
```

## Collaboration Setup

If adding collaborators:
1. Go to Settings → Collaborators
2. Click "Add people"
3. Search and add their GitHub username
4. They'll receive an invitation

## Best Practices

✅ **Do:**
- Commit frequently with meaningful messages
- Use descriptive branch names: `feature/dark-mode`, `fix/login-bug`
- Create pull requests for code review
- Keep README.md updated

❌ **Don't:**
- Commit large files (use .gitignore)
- Force push to main branch
- Share sensitive credentials
- Commit node_modules or similar

## Useful Resources

- [Git Documentation](https://git-scm.com/doc)
- [GitHub Hello World Guide](https://guides.github.com/activities/hello-world/)
- [Markdown Cheatsheet](https://github.com/adam-p/markdown-here/wiki/Markdown-Cheatsheet)
- [Flutter Package Publishing](https://dart.dev/guides/libraries/publishing)

## Troubleshooting

**"fatal: not a git repository"**
- Run `git init` first

**"Permission denied (publickey)"**
- Set up SSH keys: [GitHub SSH Setup](https://docs.github.com/en/authentication/connecting-to-github-with-ssh)

**"Updates were rejected"**
- Pull changes first: `git pull origin main`
- Then push: `git push origin main`

---

Once your repository is set up, you can share the link with others and collaborate effectively!
