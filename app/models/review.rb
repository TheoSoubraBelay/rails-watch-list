class Review < ApplicationRecord
  belongs_to :list

  validates :content, presence: true, length: { minimum: 6 }
  validates :rating, presence: true, inclusion: { in: 0..10 }
end
