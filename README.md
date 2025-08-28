# 🎬 Movie Recommendation System

A professional Machine Learning-powered movie recommendation system built with **Streamlit** and **scikit-learn**. Features multiple recommendation algorithms including Collaborative Filtering and Matrix Factorization with a beautiful, animated user interface.

![Python](https://img.shields.io/badge/python-v3.8+-blue.svg)
![Streamlit](https://img.shields.io/badge/streamlit-v1.28+-red.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

## 🚀 Live Demo

🌐 **[Try the Live Application](https://movie-recommendation-system-by-hamza.streamlit.app/)**

## ✨ Features

- **Multiple Recommendation Algorithms**:
  - User-based Collaborative Filtering
  - Item-based Collaborative Filtering  
  - Matrix Factorization (SVD)


- **Interactive Features**:
  - User selection (943 users available)
  - Adjustable recommendation count (5-20)
  - Real-time movie poster fetching
  - User demographics display

## Setup Instructions

1. **Install Dependencies**
   ```bash
   pip install -r requirements.txt
   ```

2. **Prepare Dataset**
   - Ensure `u.item,u.data,u.user` is in the same directory as `app.py`
   - The dataset should contain movies data

3. **Run the Application**
   ```bash
   streamlit run app.py
   ```


## 📁 Project Structure

```
movie-recommendation-system/
├── app.py                          # Main Streamlit application
├── requirements.txt                # Python dependencies
├── movie_recommendation_system.ipynb 
├── u.data                         # User ratings dataset
├── u.item                         # Movie information dataset
├── u.user                         # User demographics dataset
├── .streamlit/
│   ├── config.toml                # Streamlit configuration
│   └── secrets.toml               
├── .gitignore                   
└── README.md                      
```



## 🎯 Usage

1. **Select a User**: Choose from 943 available users in the sidebar
2. **Choose Algorithm**: Pick your preferred recommendation method
3. **Set Count**: Adjust the number of recommendations (5-20)
4. **Get Recommendations**: Click the button to generate personalized suggestions
5. **View Results**: See movie posters, titles, and recommendation scores


## 📊 Dataset

This project uses the **MovieLens 100K Dataset**:
- **100,000 ratings** from 943 users on 1,682 movies
- **User demographics**: age, gender, occupation
- **Movie information**: titles, genres, release dates
- **Rating scale**: 1-5 stars

## Machine Learning Algorithms

### 1. User-Based Collaborative Filtering
- Finds users with similar preferences
- Recommends movies liked by similar users
- Uses cosine similarity for user comparison

### 2. Item-Based Collaborative Filtering
- Analyzes movie similarities
- Recommends movies similar to user's preferences
- More stable than user-based approach

### 3. Matrix Factorization (SVD)
- Dimensionality reduction technique
- Discovers latent factors in user-movie interactions
- Handles sparse data effectively

## 🎨 Screenshots

### Main Interface
<img width="958" height="437" alt="main interference" src="https://github.com/user-attachments/assets/f726390d-98d5-4186-99c9-62e237becb52" />

### Recommendations
<img width="960" height="441" alt="recommendations" src="https://github.com/user-attachments/assets/f3e2c659-b493-4b9d-a37b-261ae58bd078" />



## 🙏 Acknowledgments

- MovieLens dataset by Kaggle
- TMDB for movie poster API
- Streamlit for the amazing framework
- scikit-learn for machine learning algorithms

## 📧 Contact

**Hamza Younas**
- GitHub: [@Hamzaviour](https://github.com/Hamzaviour)
- LinkedIn: [Hamza Younas](https://linkedin.com/in/hamza-younas)
- Email: hamzavelous@gmail.com

---

🌲 **Built with ❤️ using Streamlit and Machine Learning | Elevvo Pathways**
