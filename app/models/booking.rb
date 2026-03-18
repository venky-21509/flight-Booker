class Booking < ApplicationRecord
  belongs_to :flight

has_many :passengers, dependent: :destroy
accepts_nested_attributes_for :passengers, allow_destroy: true

validates :total_passengers, presence: :true,
           numericality: { greater_than: 0, less_than_or_equal_to: 4 }
end
