module Api
  module V1
    class RecipesController < ApplicationController
      before_action :authenticate_user!
      before_action :set_recipe, only: [:show, :update, :destroy]

      # GET /api/v1/recipes
      def index
        recipes = @current_user.recipes.order_by(created_at: :desc)
        render json: { count: recipes.count, recipes: recipes }, status: :ok
      end

      # GET /api/v1/recipes/:id
      def show
        render json: @recipe, status: :ok
      end

      # POST /api/v1/recipes
      def create
        recipe = @current_user.recipes.new(recipe_params)

        if recipe.save
          render json: { message: "Рецепт амжилттай үүслээ", recipe: recipe }, status: :created
        else
          render json: { errors: recipe.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PUT /api/v1/recipes/:id
      def update
        if @recipe.update(recipe_params)
          render json: { message: "Рецепт амжилттай засагдлаа", recipe: @recipe }, status: :ok
        else
          render json: { errors: @recipe.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/recipes/:id
      def destroy
        @recipe.destroy
        render json: { message: "Рецепт амжилттай устгагдлаа" }, status: :ok
      end

      private

      def set_recipe
        @recipe = @current_user.recipes.find(params[:id])
      rescue Mongoid::Errors::DocumentNotFound
        render json: { error: "Рецепт олдсонгүй" }, status: :not_found
      end

      def recipe_params
        params.permit(:name, :description, :instructions, :cook_time, :category, ingredients: [])
      end
    end
  end
end