#!/bin/bash

# GitHub Setup Script for Movie Recommendation System
# Created by Hamza Younas | Elevvo Pathways
# This script will initialize Git repository and push to GitHub

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
NC='\033[0m' # No Color

# Function to print colored output
print_header() {
    echo -e "${PURPLE}================================${NC}"
    echo -e "${PURPLE}🎬 Movie Recommendation System${NC}"
    echo -e "${PURPLE}GitHub Setup & Push Script${NC}"
    echo -e "${PURPLE}================================${NC}"
    echo ""
}

print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_input() {
    echo -e "${YELLOW}[INPUT]${NC} $1"
}

# Check prerequisites
check_prerequisites() {
    print_status "Checking prerequisites..."
    
    # Check if Git is installed
    if ! command -v git &> /dev/null; then
        print_error "Git is not installed. Please install Git first."
        exit 1
    fi
    
    # Check if we're in the right directory
    if [ ! -f "app.py" ] || [ ! -f "requirements.txt" ]; then
        print_error "Please run this script from the Movie Recommendation System directory."
        print_error "Make sure app.py and requirements.txt are present."
        exit 1
    fi
    
    print_success "Prerequisites check passed"
}

# Get user input
get_user_input() {
    print_status "Gathering repository information..."
    
    # Get GitHub username
    print_input "Enter your GitHub username:"
    read -r GITHUB_USERNAME
    if [ -z "$GITHUB_USERNAME" ]; then
        print_error "GitHub username cannot be empty"
        exit 1
    fi
    
    # Get repository name (with default)
    print_input "Enter repository name (default: movie-recommendation-system):"
    read -r REPO_NAME
    if [ -z "$REPO_NAME" ]; then
        REPO_NAME="movie-recommendation-system"
    fi
    
    # Get commit message (with default)
    print_input "Enter initial commit message (default: 'Initial commit: Movie Recommendation System'):"
    read -r COMMIT_MESSAGE
    if [ -z "$COMMIT_MESSAGE" ]; then
        COMMIT_MESSAGE="Initial commit: Movie Recommendation System"
    fi
    
    # Confirm details
    echo ""
    print_status "Repository Details:"
    echo "  GitHub Username: $GITHUB_USERNAME"
    echo "  Repository Name: $REPO_NAME"
    echo "  Repository URL: https://github.com/$GITHUB_USERNAME/$REPO_NAME"
    echo "  Commit Message: $COMMIT_MESSAGE"
    echo ""
    
    print_input "Is this correct? (y/N):"
    read -n 1 -r CONFIRM
    echo ""
    if [[ ! $CONFIRM =~ ^[Yy]$ ]]; then
        print_error "Setup cancelled by user"
        exit 1
    fi
}

# Initialize Git repository
init_git_repo() {
    print_status "Initializing Git repository..."
    
    # Remove existing .git if present
    if [ -d ".git" ]; then
        print_warning "Existing Git repository found. Removing..."
        rm -rf .git
    fi
    
    # Initialize new Git repo
    git init
    git branch -M main
    
    print_success "Git repository initialized"
}

# Create .gitignore if it doesn't exist
create_gitignore() {
    if [ ! -f ".gitignore" ]; then
        print_status "Creating .gitignore file..."
        cat > .gitignore << 'EOF'
# Streamlit secrets (contains API keys)
.streamlit/secrets.toml

# Python cache
__pycache__/
*.py[cod]
*$py.class

# Virtual environment
venv/
env/
ENV/
movie_rec_env/

# IDE files
.vscode/
.idea/
*.swp
*.swo

# OS files
.DS_Store
Thumbs.db

# Logs
*.log

# Temporary files
*.tmp
*.temp

# Jupyter Notebook checkpoints
.ipynb_checkpoints/

# PyCharm
.idea/

# VS Code
.vscode/
EOF
        print_success ".gitignore created"
    else
        print_status ".gitignore already exists"
    fi
}

# Create README.md if it doesn't exist
create_readme() {
    if [ ! -f "README.md" ]; then
        print_status "Creating README.md..."
        cat > README.md << EOF
# 🎬 Movie Recommendation System

A professional Machine Learning-powered movie recommendation system built with **Streamlit** and **scikit-learn**. Features multiple recommendation algorithms including Collaborative Filtering and Matrix Factorization with a beautiful, animated user interface.

![Python](https://img.shields.io/badge/python-v3.8+-blue.svg)
![Streamlit](https://img.shields.io/badge/streamlit-v1.28+-red.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

## ✨ Features

- **Multiple Recommendation Algorithms**:
  - User-based Collaborative Filtering
  - Item-based Collaborative Filtering  
  - Matrix Factorization (SVD)

- **Professional UI**:
  - Animated gradient banners
  - Movie posters from TMDB API
  - Responsive grid layout
  - Professional styling with custom themes

- **Interactive Features**:
  - User selection (943 users available)
  - Adjustable recommendation count (5-20)
  - Real-time movie poster fetching
  - User demographics display

## 🚀 Quick Start

### 1. Clone the Repository
\`\`\`bash
git clone https://github.com/$GITHUB_USERNAME/$REPO_NAME.git
cd $REPO_NAME
\`\`\`

### 2. Install Dependencies
\`\`\`bash
pip install -r requirements.txt
\`\`\`

### 3. Run the Application
\`\`\`bash
streamlit run app.py
\`\`\`

### 4. Open in Browser
Navigate to \`http://localhost:8501\`

## 🎯 Usage

1. **Select a User**: Choose from 943 available users in the sidebar
2. **Choose Algorithm**: Pick your preferred recommendation method
3. **Set Count**: Adjust the number of recommendations (5-20)
4. **Get Recommendations**: Click the button to generate personalized suggestions
5. **View Results**: See movie posters, titles, and recommendation scores

## 🚀 Deploy to Streamlit Cloud

1. Fork this repository
2. Go to [share.streamlit.io](https://share.streamlit.io)
3. Connect your GitHub account
4. Select this repository
5. Set main file: \`app.py\`
6. Add TMDB API key to secrets

## 📊 Dataset

This project uses the **MovieLens 100K Dataset**:
- **100,000 ratings** from 943 users on 1,682 movies
- **User demographics**: age, gender, occupation
- **Movie information**: titles, genres, release dates

## 🤖 Machine Learning Algorithms

### 1. User-Based Collaborative Filtering
- Finds users with similar preferences
- Recommends movies liked by similar users

### 2. Item-Based Collaborative Filtering
- Analyzes movie similarities
- Recommends movies similar to user's preferences

### 3. Matrix Factorization (SVD)
- Dimensionality reduction technique
- Discovers latent factors in user-movie interactions

## 👨‍💻 Author

**Hamza Younas**
- GitHub: [@$GITHUB_USERNAME](https://github.com/$GITHUB_USERNAME)
- Organization: **Elevvo Pathways**

## 📝 License

This project is licensed under the MIT License.

## 🙏 Acknowledgments

- MovieLens dataset by GroupLens Research
- TMDB for movie poster API
- Streamlit for the amazing framework

---

⭐ **Star this repository if you found it helpful!**

**Created with ❤️ by Hamza Younas | Elevvo Pathways**
EOF
        print_success "README.md created"
    else
        print_status "README.md already exists"
    fi
}

# Stage and commit files
commit_files() {
    print_status "Staging and committing files..."
    
    # Add all files except secrets
    git add .
    
    # Check if there are files to commit
    if git diff --staged --quiet; then
        print_warning "No changes to commit"
        return
    fi
    
    # Commit files
    git commit -m "$COMMIT_MESSAGE"
    
    print_success "Files committed successfully"
}

# Add remote and push to GitHub
push_to_github() {
    print_status "Adding GitHub remote and pushing..."
    
    # Add remote origin
    REPO_URL="https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
    git remote add origin "$REPO_URL"
    
    # Push to GitHub
    print_status "Pushing to GitHub..."
    print_warning "You may need to enter your GitHub credentials"
    
    if git push -u origin main; then
        print_success "Successfully pushed to GitHub!"
    else
        print_error "Failed to push to GitHub"
        print_warning "Make sure:"
        print_warning "1. The repository exists on GitHub: $REPO_URL"
        print_warning "2. You have write access to the repository"
        print_warning "3. Your GitHub credentials are correct"
        exit 1
    fi
}

# Display completion message
show_completion() {
    echo ""
    echo "🎉 GitHub Setup Complete!"
    echo "========================="
    echo ""
    echo "✅ Repository Details:"
    echo "   📁 Repository: https://github.com/$GITHUB_USERNAME/$REPO_NAME"
    echo "   🌐 Clone URL: git clone https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
    echo ""
    echo "🚀 Next Steps:"
    echo "   1. Visit your repository: https://github.com/$GITHUB_USERNAME/$REPO_NAME"
    echo "   2. Deploy to Streamlit Cloud:"
    echo "      • Go to https://share.streamlit.io"
    echo "      • Connect this repository"
    echo "      • Set main file: app.py"
    echo "      • Add TMDB API key to secrets"
    echo ""
    echo "🎬 Your Movie Recommendation System is now on GitHub!"
    echo ""
    echo "Created by Hamza Younas | Elevvo Pathways"
}

# Main function
main() {
    print_header
    check_prerequisites
    get_user_input
    init_git_repo
    create_gitignore
    create_readme
    commit_files
    push_to_github
    show_completion
}

# Handle script interruption
trap 'print_error "Script interrupted by user"; exit 1' INT

# Run main function
main "$@"
