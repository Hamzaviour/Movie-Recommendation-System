# 🚀 GitHub Push Guide

This guide will help you automatically push your Movie Recommendation System to GitHub using the provided setup scripts.

## 📋 Prerequisites

Before running the setup script, make sure you have:

1. **Git installed** on your system
2. **GitHub account** created
3. **GitHub repository** created (empty repository)
4. **GitHub credentials** ready (username/password or token)

## 🔧 Setup Scripts

Two scripts are provided for different operating systems:

- **`setup_github.sh`** - For Linux/Mac/WSL
- **`setup_github.bat`** - For Windows Command Prompt

## 🐧 Linux/Mac/WSL Instructions

### Step 1: Make Script Executable
```bash
chmod +x setup_github.sh
```

### Step 2: Run the Script
```bash
./setup_github.sh
```

### Step 3: Follow the Prompts
The script will ask for:
- **GitHub Username**: Your GitHub username
- **Repository Name**: Default is `movie-recommendation-system`
- **Commit Message**: Default is `"Initial commit: Movie Recommendation System"`

### Example:
```bash
$ ./setup_github.sh

================================
🎬 Movie Recommendation System
GitHub Setup & Push Script
================================

[INFO] Checking prerequisites...
[SUCCESS] Prerequisites check passed
[INFO] Gathering repository information...
[INPUT] Enter your GitHub username:
hamza-younas
[INPUT] Enter repository name (default: movie-recommendation-system):
movie-recommendation-system
[INPUT] Enter initial commit message (default: 'Initial commit: Movie Recommendation System'):
Initial commit: Movie Recommendation System

[INFO] Repository Details:
  GitHub Username: hamza-younas
  Repository Name: movie-recommendation-system
  Repository URL: https://github.com/hamza-younas/movie-recommendation-system
  Commit Message: Initial commit: Movie Recommendation System

[INPUT] Is this correct? (y/N):
y
```

## 🪟 Windows Instructions

### Step 1: Open Command Prompt
- Press `Win + R`
- Type `cmd` and press Enter
- Navigate to your project directory

### Step 2: Run the Script
```cmd
setup_github.bat
```

### Step 3: Follow the Prompts
Same as Linux/Mac version but in Windows Command Prompt interface.

## 🔐 GitHub Authentication

When pushing to GitHub, you'll need to authenticate:

### Option 1: Username/Password (Deprecated)
- GitHub username
- Personal Access Token (not regular password)

### Option 2: SSH Key (Recommended)
Set up SSH key for seamless authentication:

```bash
# Generate SSH key
ssh-keygen -t rsa -b 4096 -c "your.email@example.com"

# Add to SSH agent
ssh-add ~/.ssh/id_rsa

# Copy public key to GitHub
cat ~/.ssh/id_rsa.pub
```

Then add the public key to your GitHub account in Settings → SSH Keys.

## 📁 What the Script Does

### 1. **Prerequisites Check**
- Verifies Git is installed
- Checks if you're in the correct directory
- Ensures required files exist

### 2. **Repository Initialization**
- Removes existing `.git` folder (if any)
- Initializes new Git repository
- Sets default branch to `main`

### 3. **File Creation**
- Creates `.gitignore` with proper rules
- Creates `README.md` with your GitHub username
- Ensures secrets are not committed

### 4. **Git Operations**
- Stages all files
- Creates initial commit
- Adds GitHub remote
- Pushes to GitHub

### 5. **Success Confirmation**
- Shows repository URL
- Provides next steps
- Displays deployment instructions

## 🎯 Expected Output

After successful execution:

```
🎉 GitHub Setup Complete!
=========================

✅ Repository Details:
   📁 Repository: https://github.com/your-username/movie-recommendation-system
   🌐 Clone URL: git clone https://github.com/your-username/movie-recommendation-system.git

🚀 Next Steps:
   1. Visit your repository: https://github.com/your-username/movie-recommendation-system
   2. Deploy to Streamlit Cloud:
      • Go to https://share.streamlit.io
      • Connect this repository
      • Set main file: app.py
      • Add TMDB API key to secrets

🎬 Your Movie Recommendation System is now on GitHub!
```

## ❗ Troubleshooting

### Common Issues:

#### 1. "Git not found"
**Solution**: Install Git from [git-scm.com](https://git-scm.com/)

#### 2. "Repository does not exist"
**Solution**: Create the repository on GitHub first:
1. Go to [github.com](https://github.com)
2. Click "New repository"
3. Use the same name you entered in the script
4. Don't initialize with README (script creates one)

#### 3. "Authentication failed"
**Solutions**:
- Use Personal Access Token instead of password
- Set up SSH key authentication
- Check username spelling

#### 4. "Permission denied"
**Solutions**:
- Make sure you own the repository
- Check if repository name is correct
- Verify GitHub username

#### 5. "Files already exist"
**Solution**: The script handles this automatically by removing existing `.git` folder

## 🔄 Re-running the Script

If you need to run the script again:

1. **Delete the repository** on GitHub (if created)
2. **Create a new empty repository** with the same name
3. **Run the script again**

Or manually reset:
```bash
# Remove Git history
rm -rf .git

# Re-run script
./setup_github.sh
```

## 🎉 Success!

Once the script completes successfully:

1. ✅ Your code is on GitHub
2. ✅ Repository is properly configured
3. ✅ Ready for Streamlit Cloud deployment
4. ✅ Professional README created
5. ✅ Proper `.gitignore` in place

## 🚀 Next Steps

After successful GitHub push:

1. **Visit your repository** to verify files
2. **Deploy to Streamlit Cloud**:
   - Go to [share.streamlit.io](https://share.streamlit.io)
   - Connect your GitHub repository
   - Set main file: `app.py`
   - Add TMDB API key to secrets
3. **Share your project** with others!

---

**Created by Hamza Younas | Elevvo Pathways**
