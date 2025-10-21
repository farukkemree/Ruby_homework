class Tag < ApplicationRecord
  # 5 model için ekstra puan kısmı (Çoktan-Çoğa ilişki)
  has_many :post_tags, dependent: :destroy
  has_many :posts, through: :post_tags
end