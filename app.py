import streamlit as st
import pandas as pd
import numpy as np
from sklearn.metrics.pairwise import cosine_similarity
from sklearn.decomposition import TruncatedSVD
import requests
from PIL import Image
import io
import warnings
warnings.filterwarnings('ignore')

try:
    TMDB_API_KEY = st.secrets["api_keys"]["TMDB_API_KEY"]
except:
    TMDB_API_KEY = "810b2ba1024577ad815387dd0a655958"
TMDB_BASE_URL = "https://api.themoviedb.org/3"
TMDB_IMAGE_BASE_URL = "https://image.tmdb.org/t/p/w500"

st.set_page_config(
    page_title="Movie Recommendation System",
    page_icon="🎬",
    layout="wide",
    initial_sidebar_state="expanded"
)

st.markdown("""
<style>
    .main-header {
        text-align: center;
        padding: 2rem 0;
        background: linear-gradient(45deg, #667eea, #764ba2, #667eea, #764ba2);
        background-size: 400% 400%;
        color: white;
        border-radius: 10px;
        margin-bottom: 2rem;
        animation: gradientShift 4s ease infinite;
        box-shadow: 0 4px 20px rgba(102, 126, 234, 0.3);
    }
    
    @keyframes gradientShift {
        0% {
            background-position: 0% 50%;
        }
        50% {
            background-position: 100% 50%;
        }
        100% {
            background-position: 0% 50%;
        }
    }
    
    .main-header h1 {
        font-size: 3rem;
        font-weight: bold;
        text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        animation: titleGlow 3s ease-in-out infinite alternate;
    }
    
    @keyframes titleGlow {
        from {
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3), 0 0 10px rgba(255, 255, 255, 0.2);
        }
        to {
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3), 0 0 20px rgba(255, 255, 255, 0.4);
        }
    }
    
    .sub-header {
        text-align: center;
        color: #666;
        font-size: 1.2rem;
        margin-bottom: 2rem;
    }
    
    .floating-creator {
        position: fixed;
        bottom: 20px;
        right: 20px;
        background: linear-gradient(45deg, #667eea, #764ba2, #667eea, #764ba2);
        background-size: 400% 400%;
        padding: 12px 20px;
        border-radius: 30px;
        box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
        z-index: 1000;
        font-size: 0.9rem;
        color: white;
        font-weight: 600;
        text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
        animation: creatorFloat 3s ease-in-out infinite, gradientShift 4s ease infinite;
        border: 2px solid rgba(255, 255, 255, 0.3);
        backdrop-filter: blur(10px);
    }
    
    @keyframes creatorFloat {
        0%, 100% {
            transform: translateY(0px);
        }
        50% {
            transform: translateY(-5px);
        }
    }
    
    .movie-card {
        background: white;
        border-radius: 10px;
        padding: 1rem;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        margin-bottom: 1rem;
        border: 1px solid #f0f0f0;
    }
    
    .movie-title {
        font-weight: bold;
        font-size: 1.1rem;
        color: #333;
        margin-bottom: 0.5rem;
    }
    
    .movie-score {
        color: #667eea;
        font-weight: 500;
    }
    
    .sidebar-header {
        background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 1rem;
        border-radius: 10px;
        text-align: center;
        margin-bottom: 1rem;
    }
    
    .stSelectbox > div > div {
        background-color: #f8f9fa;
    }
    
    .stButton > button {
        background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
        color: white;
        border: none;
        border-radius: 25px;
        padding: 0.5rem 2rem;
        font-weight: 500;
    }
    
    .stButton > button:hover {
        background: linear-gradient(90deg, #5a67d8 0%, #6b46c1 100%);
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    }
</style>
""", unsafe_allow_html=True)

st.markdown("""
<div class="floating-creator">
    Created by Hamza Younas
</div>
""", unsafe_allow_html=True)

class MovieRecommendationSystem:
    def __init__(self):
        self.ratings = None
        self.movies = None
        self.users = None
        self.user_item_matrix = None
        self.user_similarity = None
        self.item_similarity = None
        self.svd_model = None
        self.matrix_factorized = None
    
    @st.cache_data
    def load_data(_self):
        try:
            _self.ratings = pd.read_csv('u.data', sep='\t', names=['user_id', 'item_id', 'rating', 'timestamp'])
            _self.movies = pd.read_csv('u.item', sep='|', encoding='latin-1', 
                                     names=['item_id', 'title', 'release_date', 'video_release_date', 'imdb_url'] + 
                                     [f'genre_{i}' for i in range(19)])
            _self.users = pd.read_csv('u.user', sep='|', names=['user_id', 'age', 'gender', 'occupation', 'zip_code'])
            
            _self.user_item_matrix = _self.ratings.pivot_table(index='user_id', columns='item_id', values='rating').fillna(0)
            return True
        except Exception as e:
            st.error(f"Error loading data: {str(e)}")
            return False
    
    @st.cache_data
    def compute_similarities(_self):
        user_sim = cosine_similarity(_self.user_item_matrix)
        _self.user_similarity = pd.DataFrame(user_sim, index=_self.user_item_matrix.index, columns=_self.user_item_matrix.index)
        
        item_sim = cosine_similarity(_self.user_item_matrix.T)
        _self.item_similarity = pd.DataFrame(item_sim, index=_self.user_item_matrix.columns, columns=_self.user_item_matrix.columns)
    
    @st.cache_data
    def train_svd(_self, n_components=50):
        _self.svd_model = TruncatedSVD(n_components=n_components, random_state=42)
        _self.matrix_factorized = _self.svd_model.fit_transform(_self.user_item_matrix)
    
    def get_user_recommendations(self, user_id, n_recommendations=10):
        if user_id not in self.user_item_matrix.index:
            return []
        
        user_ratings = self.user_item_matrix.loc[user_id]
        similar_users = self.user_similarity[user_id].sort_values(ascending=False)[1:11]
        
        recommendations = {}
        
        for similar_user, similarity_score in similar_users.items():
            similar_user_ratings = self.user_item_matrix.loc[similar_user]
            
            for item_id, rating in similar_user_ratings.items():
                if rating > 0 and user_ratings[item_id] == 0:
                    if item_id not in recommendations:
                        recommendations[item_id] = 0
                    recommendations[item_id] += similarity_score * rating
        
        sorted_recommendations = sorted(recommendations.items(), key=lambda x: x[1], reverse=True)
        top_recommendations = sorted_recommendations[:n_recommendations]
        
        result = []
        for item_id, score in top_recommendations:
            movie_title = self.movies[self.movies['item_id'] == item_id]['title'].iloc[0]
            result.append((item_id, movie_title, score))
        
        return result
    
    def get_item_recommendations(self, user_id, n_recommendations=10):
        if user_id not in self.user_item_matrix.index:
            return []
        
        user_ratings = self.user_item_matrix.loc[user_id]
        rated_items = user_ratings[user_ratings > 0]
        
        recommendations = {}
        
        for item_id, rating in rated_items.items():
            similar_items = self.item_similarity[item_id].sort_values(ascending=False)[1:11]
            
            for similar_item, similarity_score in similar_items.items():
                if user_ratings[similar_item] == 0:
                    if similar_item not in recommendations:
                        recommendations[similar_item] = 0
                    recommendations[similar_item] += similarity_score * rating
        
        sorted_recommendations = sorted(recommendations.items(), key=lambda x: x[1], reverse=True)
        top_recommendations = sorted_recommendations[:n_recommendations]
        
        result = []
        for item_id, score in top_recommendations:
            movie_title = self.movies[self.movies['item_id'] == item_id]['title'].iloc[0]
            result.append((item_id, movie_title, score))
        
        return result
    
    def get_svd_recommendations(self, user_id, n_recommendations=10):
        if user_id not in self.user_item_matrix.index:
            return []
        
        user_idx = list(self.user_item_matrix.index).index(user_id)
        user_vector = self.matrix_factorized[user_idx].reshape(1, -1)
        
        predicted_ratings = self.svd_model.inverse_transform(user_vector)[0]
        user_ratings = self.user_item_matrix.loc[user_id]
        
        recommendations = []
        for i, (item_id, original_rating) in enumerate(user_ratings.items()):
            if original_rating == 0:
                predicted_rating = predicted_ratings[i]
                recommendations.append((item_id, predicted_rating))
        
        recommendations.sort(key=lambda x: x[1], reverse=True)
        top_recommendations = recommendations[:n_recommendations]
        
        result = []
        for item_id, score in top_recommendations:
            movie_title = self.movies[self.movies['item_id'] == item_id]['title'].iloc[0]
            result.append((item_id, movie_title, score))
        
        return result
    
    def get_user_info(self, user_id):
        if user_id in self.users['user_id'].values:
            user_data = self.users[self.users['user_id'] == user_id].iloc[0]
            user_ratings = self.ratings[self.ratings['user_id'] == user_id]
            return {
                'age': user_data['age'],
                'gender': user_data['gender'],
                'occupation': user_data['occupation'],
                'total_ratings': len(user_ratings),
                'avg_rating': user_ratings['rating'].mean()
            }
        return None

def search_movie_tmdb(movie_title):
    try:
        clean_title = movie_title.split('(')[0].strip()
        
        search_url = f"{TMDB_BASE_URL}/search/movie"
        params = {
            'api_key': TMDB_API_KEY,
            'query': clean_title
        }
        
        response = requests.get(search_url, params=params, timeout=5)
        if response.status_code == 200:
            data = response.json()
            if data['results']:
                poster_path = data['results'][0].get('poster_path')
                if poster_path:
                    return f"{TMDB_IMAGE_BASE_URL}{poster_path}"
        return None
    except:
        return None

def get_movie_image(poster_url):
    try:
        response = requests.get(poster_url, timeout=5)
        if response.status_code == 200:
            return Image.open(io.BytesIO(response.content))
        return None
    except:
        return None

def display_movie_recommendations(recommendations, title):
    st.subheader(title)
    
    if not recommendations:
        st.warning("No recommendations available for this user.")
        return
    
    cols_per_row = 3
    for i in range(0, len(recommendations), cols_per_row):
        cols = st.columns(cols_per_row)
        
        for j, col in enumerate(cols):
            if i + j < len(recommendations):
                item_id, movie_title, score = recommendations[i + j]
                
                with col:
                    with st.container():
                        st.markdown('<div class="movie-card">', unsafe_allow_html=True)
                        
                        poster_url = search_movie_tmdb(movie_title)
                        if poster_url:
                            try:
                                movie_image = get_movie_image(poster_url)
                                if movie_image:
                                    st.image(movie_image, use_container_width=True)
                            except:
                                st.image("https://via.placeholder.com/300x450?text=No+Image", use_container_width=True)
                        else:
                            st.image("https://via.placeholder.com/300x450?text=No+Image", use_container_width=True)
                        
                        st.markdown(f'<div class="movie-title">{movie_title}</div>', unsafe_allow_html=True)
                        st.markdown(f'<div class="movie-score">Score: {score:.3f}</div>', unsafe_allow_html=True)
                        
                        st.markdown('</div>', unsafe_allow_html=True)

def main():
    st.markdown("""
    <div class="main-header">
        <div style="font-size: 4rem; margin-bottom: 0.5rem;">🎬</div>
        <h1>Movie Recommendation System</h1>
        <p style="font-size: 1.3rem; margin: 1rem 0; opacity: 0.9; font-weight: 500;">
            Machine Learning Recommendation using Collaborative Filtering & Matrix Factorization
        </p>
        <p style="font-size: 1.1rem; margin-top: 1rem; opacity: 0.8; font-weight: 400;">
            Elevvo Pathways
        </p>
    </div>
    """, unsafe_allow_html=True)
    
    @st.cache_resource
    def initialize_system():
        system = MovieRecommendationSystem()
        if system.load_data():
            system.compute_similarities()
            system.train_svd()
            return system
        return None
    
    rec_system = initialize_system()
    
    if rec_system is None:
        st.error("Failed to load the recommendation system. Please check your data files.")
        return
    
    with st.sidebar:
        st.markdown("""
        <div class="sidebar-header">
            <h3>Recommendation Settings</h3>
        </div>
        """, unsafe_allow_html=True)
        
        user_ids = sorted(rec_system.users['user_id'].unique())
        selected_user = st.selectbox(
            "Select User ID:",
            user_ids,
            index=0
        )
        
        method = st.selectbox(
            "Recommendation Method:",
            ["User-based Collaborative Filtering", "Item-based Collaborative Filtering", "Matrix Factorization (SVD)"]
        )
        
        num_recommendations = st.slider(
            "Number of Recommendations:",
            min_value=5,
            max_value=20,
            value=10,
            step=1
        )
        
        get_recommendations = st.button("Get Recommendations", type="primary")
    
    col1, col2 = st.columns([2, 1])
    
    with col2:
        st.subheader("User Information")
        user_info = rec_system.get_user_info(selected_user)
        
        if user_info:
            st.info(f"""
            **User ID:** {selected_user}
            
            **Age:** {user_info['age']}
            
            **Gender:** {user_info['gender'].title()}
            
            **Occupation:** {user_info['occupation'].title()}
            
            **Total Ratings:** {user_info['total_ratings']}
            
            **Average Rating:** {user_info['avg_rating']:.2f}/5
            """)
        else:
            st.warning("User information not available.")
    
    with col1:
        if get_recommendations:
            with st.spinner("Generating recommendations..."):
                if method == "User-based Collaborative Filtering":
                    recommendations = rec_system.get_user_recommendations(selected_user, num_recommendations)
                    method_title = "User-based Collaborative Filtering Recommendations"
                elif method == "Item-based Collaborative Filtering":
                    recommendations = rec_system.get_item_recommendations(selected_user, num_recommendations)
                    method_title = "Item-based Collaborative Filtering Recommendations"
                else:
                    recommendations = rec_system.get_svd_recommendations(selected_user, num_recommendations)
                    method_title = "Matrix Factorization (SVD) Recommendations"
                
                display_movie_recommendations(recommendations, method_title)
        else:
            st.markdown("""
            <div style="text-align: center; padding: 3rem; color: #666;">
                <h3>Welcome to the Movie Recommendation System</h3>
                <p>Select a user and recommendation method from the sidebar, then click "Get Recommendations" to see personalized movie suggestions.</p>
                <p>This system uses collaborative filtering and matrix factorization techniques to provide accurate recommendations based on user preferences and movie similarities.</p>
            </div>
            """, unsafe_allow_html=True)
    
    st.markdown("---")
    st.markdown("""
    <div style="text-align: center; color: #666; padding: 1rem;">
        <p>This recommendation system uses the MovieLens 100K dataset and implements multiple collaborative filtering algorithms.</p>
    </div>
    """, unsafe_allow_html=True)

if __name__ == "__main__":
    main()