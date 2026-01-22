class Order < ApplicationRecord

  scope :paid, -> { where(status: 'paid') }
  scope :pending, -> { where(status: 'pending') }
  scope :shipped_last_week, -> { where(status: 'shipped').where('created_at >= ?', 1.week.ago) }

end
