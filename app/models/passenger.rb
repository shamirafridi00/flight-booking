class Passenger < ApplicationRecord
  belongs_to :booking

  # Validations
  validates :name, presence: true, length: { minimum: 2 }
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
