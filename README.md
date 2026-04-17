# 🍖 Rails Recipe API

A RESTful API for managing Mongolian recipes, built with Ruby on Rails 8 and MongoDB Atlas.

## Tech Stack

- **Ruby** 3.x
- **Rails** 8.1.3 (API mode)
- **MongoDB Atlas** (cloud database)
- **Mongoid** (ODM for MongoDB)
- **JWT** (authentication)
- **bcrypt** (password hashing)

## Features

- User registration and login with JWT authentication
- Full CRUD for recipes (Create, Read, Update, Delete)
- Protected routes — only authenticated users can manage recipes
- Ownership check — users can only edit/delete their own recipes
- Categories: мах, гурил, цагаан_идээ, ногоо, бусад

## Getting Started

### Prerequisites

- Ruby 3.x (via rbenv)
- Rails 8.x
- MongoDB Atlas account

### Installation

```bash
git clone https://github.com/<your-username>/rails-recipe-api.git
cd rails-recipe-api
bundle install
```

### Environment Variables

Create a `.env` file in the root directory:

```env
MONGODB_URI=mongodb+srv://<username>:<password>@cluster0.xxxxx.mongodb.net/recipe_api_development?authSource=admin&appName=Cluster0
JWT_SECRET=your_jwt_secret_key
```

### Run the server

```bash
rails server
```

Server runs on `http://localhost:3000`

---

## API Endpoints

### Auth

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/v1/auth/register` | Register new user |
| POST | `/api/v1/auth/login` | Login and get JWT token |

#### Register

```http
POST /api/v1/auth/register
Content-Type: application/json

{
  "username": "dino",
  "email": "dino@gmail.com",
  "password": "Password123"
}
```

**Response:**
```json
{
  "message": "Бүртгэл амжилттай",
  "token": "<jwt_token>",
  "user": {
    "id": "...",
    "username": "dino",
    "email": "dino@gmail.com"
  }
}
```

#### Login

```http
POST /api/v1/auth/login
Content-Type: application/json

{
  "email": "dino@gmail.com",
  "password": "Password123"
}
```

**Response:**
```json
{
  "message": "Нэвтрэлт амжилттай",
  "token": "<jwt_token>",
  "user": {
    "id": "...",
    "username": "dino",
    "email": "dino@gmail.com"
  }
}
```

---

### Recipes

> All recipe endpoints require `Authorization: Bearer <token>` header.

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/v1/recipes` | Get all recipes |
| GET | `/api/v1/recipes/:id` | Get single recipe |
| POST | `/api/v1/recipes` | Create a recipe |
| PUT | `/api/v1/recipes/:id` | Update a recipe |
| DELETE | `/api/v1/recipes/:id` | Delete a recipe |

#### Create Recipe

```http
POST /api/v1/recipes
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
```

**Recipe categories:** `мах` | `гурил` | `цагаан_идээ` | `ногоо` | `бусад`

---

## Project Structure

```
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
```

## Author

**Dino** — [github.com/your-username](https://github.com/your-username)

Built as part of an 8-month learning journey to become a Junior Fullstack Engineer.
