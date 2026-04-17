🍖 Rails Recipe API
A RESTful API for managing Mongolian recipes, built with Ruby on Rails 8 and MongoDB Atlas.
Tech Stack

Ruby 3.x
Rails 8.1.3 (API mode)
MongoDB Atlas (cloud database)
Mongoid (ODM for MongoDB)
JWT (authentication)
bcrypt (password hashing)

Features

User registration and login with JWT authentication
Full CRUD for recipes (Create, Read, Update, Delete)
Protected routes — only authenticated users can manage recipes
Ownership check — users can only edit/delete their own recipes
Categories: мах, гурил, цагаан_идээ, ногоо, бусад

Getting Started
Prerequisites

Ruby 3.x (via rbenv)
Rails 8.x
MongoDB Atlas account

Installation
bashgit clone https://github.com/<your-username>/rails-recipe-api.git
cd rails-recipe-api
bundle install
Environment Variables
Create a .env file in the root directory:
envMONGODB_URI=mongodb+srv://<username>:<password>@cluster0.xxxxx.mongodb.net/recipe_api_development?authSource=admin&appName=Cluster0
JWT_SECRET=your_jwt_secret_key
Run the server
bashrails server
Server runs on http://localhost:3000

API Endpoints
Auth
MethodEndpointDescriptionPOST/api/v1/auth/registerRegister new userPOST/api/v1/auth/loginLogin and get JWT token
Register
httpPOST /api/v1/auth/register
Content-Type: application/json

{
  "username": "dino",
  "email": "dino@gmail.com",
  "password": "Password123"
}
Response:
json{
  "message": "Бүртгэл амжилттай",
  "token": "<jwt_token>",
  "user": {
    "id": "...",
    "username": "dino",
    "email": "dino@gmail.com"
  }
}
Login
httpPOST /api/v1/auth/login
Content-Type: application/json

{
  "email": "dino@gmail.com",
  "password": "Password123"
}
Response:
json{
  "message": "Нэвтрэлт амжилттай",
  "token": "<jwt_token>",
  "user": {
    "id": "...",
    "username": "dino",
    "email": "dino@gmail.com"
  }
}

Recipes

All recipe endpoints require Authorization: Bearer <token> header.

MethodEndpointDescriptionGET/api/v1/recipesGet all recipesGET/api/v1/recipes/:idGet single recipePOST/api/v1/recipesCreate a recipePUT/api/v1/recipes/:idUpdate a recipeDELETE/api/v1/recipes/:idDelete a recipe
Create Recipe
httpPOST /api/v1/recipes
Authorization: Bearer <token>
Content-Type: application/json

{
  "name": "Банштай шөл",
  "description": "Монгол гэрийн банш",
  "ingredients": ["гурил", "мах", "сонгино", "давс"],
  "instructions": "Банш бэлдэж шөлд хийнэ",
  "category": "мах",
  "prep_time": 30,
  "cook_time": 20,
  "servings": 4
}
Recipe categories: мах | гурил | цагаан_идээ | ногоо | бусад

Project Structure
recipe-api/
├── app/
│   ├── controllers/
│   │   ├── application_controller.rb    # JWT authentication
│   │   └── api/v1/
│   │       ├── auth_controller.rb       # Register, Login
│   │       └── recipes_controller.rb   # CRUD
│   └── models/
│       ├── user.rb                      # User model + bcrypt
│       └── recipe.rb                    # Recipe model
├── config/
│   ├── routes.rb                        # API routes
│   └── mongoid.yml                      # MongoDB config
├── Gemfile
└── .env                                 # Environment variables (not committed)
Author
Dino — github.com/your-username
Built as part of an 8-month learning journey to become a Junior Fullstack Engineer.ProgressSee task progress for longer tasks.Working folderREADME.mdContextTrack tools and referenced files used in this task.(function(){function c(){var b=a.contentDocument||a.contentWindow.document;if(b){var d=b.createElement('script');d.nonce='sek+4XRTAdp9kBEj08JHgw==';d.innerHTML="window.__CF$cv$params={r:'9edc6081ac1f3cf1',t:'MTc3NjQzODg0MA=='};var a=document.createElement('script');a.nonce='sek+4XRTAdp9kBEj08JHgw==';a.src='/cdn-cgi/challenge-platform/scripts/jsd/main.js';document.getElementsByTagName('head')[0].appendChild(a);";b.getElementsByTagName('head')[0].appendChild(d)}}if(document.body){var a=document.createElement('iframe');a.height=1;a.width=1;a.style.position='absolute';a.style.top=0;a.style.left=0;a.style.border='none';a.style.visibility='hidden';document.body.appendChild(a);if('loading'!==document.readyState)c();else if(window.addEventListener)document.addEventListener('DOMContentLoaded',c);else{var e=document.onreadystatechange||function(){};document.onreadystatechange=function(b){e(b);'loading'!==document.readyState&&(document.onreadystatechange=e,c())}}}})();