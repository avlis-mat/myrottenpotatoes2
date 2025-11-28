class Movie < ApplicationRecord
    #Relacionamentos
    has_many :reviews, dependent: :destroy
    has_many :users, through: :reviews

    #Validações
    validates :title, presence: true
    validates :rating, inclusion: { in: %w(G PG PG-13 R NC-17), 
                                message: "%{value} não é uma classificação válida." }
    #média das avaliações
    def average_rating
        return 0 if reviews.empty?
        reviews.average(:rating).round(1)
    end

    #número de avaliações
    def reviews_count
        reviews.count
    end
end
