class Post < ApplicationRecord
  belongs_to :author
  has_many :comments, dependent: :destroy

  # 5 model için ekstra puan kısmı (Çoktan-Çoğa ilişki)
  has_many :post_tags, dependent: :destroy
  has_many :tags, through: :post_tags
end