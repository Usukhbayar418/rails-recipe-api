class Recipe
  include Mongoid::Document
  include Mongoid::Timestamps

  field :name, type: String
  field :description, type: String
  field :ingredients, type: Array
  field :instructions, type: String
  field :cook_time, type: Integer
  field :category, type: String

  # Validation
  validates :name, presence: true
  validates :description, presence: true
  validates :instructions, presence: true
  validates :cook_time, presence: true, numericality: { greater_than: 0 }
  validates :category, inclusion: { in: %w[мах гурил цагаан_идээ ногоо бусад] }

  # Association
  belongs_to :user
end