Cel:
•	Stwórz scope do pobierania tylko opłaconych zamówień (paid)
•	Scope do zamówień nieopłaconych (pending)
•	Scope do zamówień wysłanych w ciągu ostatniego tygodnia


scope :paid, -> { where(status: 'paid') }
scope :pending, -> { where(status: 'pending') }
scope :shipped_last_week, -> { where(status: 'shipped').where('created_at >= ?', 1.week.ago) }