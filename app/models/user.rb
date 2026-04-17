class User
  include Mongoid::Document
  include Mongoid::Timestamps

  field :username, type: String
  field :email, type: String
  field :password_digest, type: String

  # Validation
  validates :username, presence: true, uniqueness: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, presence: true, length: { minimum: 6 }, if: :new_record?

  # Association
  has_many :recipes, dependent: :destroy

  # BCrypt
  include ActiveModel::SecurePassword
  has_secure_password
end