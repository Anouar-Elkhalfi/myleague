class Referee < ApplicationRecord
  belongs_to :user
  has_many :matches
end
