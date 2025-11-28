class Review < ApplicationRecord
  #Relacionamentos
  belongs_to :movie
  belongs_to :user

  #validações
  validates :title, presence: true, length: { minimum: 3, maximum: 100}
  validates :content, presence: true, length: { minimum: 10 }
  validates :rating, presence: true, 
            inclusion: { in: 1..5, message:"A avaliação deve estar entre 1 e 5" }
  validates :user_id, uniqueness: { scope: :movie_id, message: "Você já avaliou este filme"}

end
