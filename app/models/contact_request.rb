# frozen_string_literal: true

class ContactRequest < ApplicationRecord
  enum :status, { new_request: "new", read: "read", replied: "replied" }

  validates :name, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :company, presence: true
  validates :message, presence: true

  scope :recent, -> { order(created_at: :desc) }
end
