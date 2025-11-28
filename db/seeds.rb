# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Limpar dados existentes
Review.destroy_all
User.destroy_all
Movie.destroy_all

# Criar usuários
users = [
  { username: 'Mateus', email: 'mateus@email.com', password: 'senha123' },
  { username: 'maria', email: 'maria@example.com', password: 'senha123' },
  { username: 'carlos', email: 'carlos@example.com', password: 'senha123' }
]

created_users = users.map do |user_data|
  User.create!(user_data)
end

# Criar filmes
movies = [
  { title: 'Aladdin', rating: 'G', release_date: '25-Nov-1992', 
    description: 'Um jovem encontra uma lâmpada mágica.' },
  { title: 'The Terminator', rating: 'R', release_date: '26-Oct-1984',
    description: 'Um cyborg assassino é enviado do futuro.' },
  { title: 'When Harry Met Sally', rating: 'R', release_date: '21-Jul-1989',
    description: 'Amigos descobrem o amor.' },
  { title: 'The Help', rating: 'PG-13', release_date: '10-Aug-2011',
    description: 'História sobre empregadas domésticas.' },
  { title: 'Chocolat', rating: 'PG-13', release_date: '5-Jan-2001',
    description: 'Uma chocolateria transforma uma vila.' },
  { title: 'Amelie', rating: 'R', release_date: '25-Apr-2001',
    description: 'Garçonete francesa muda vidas.' }
]

created_movies = movies.map do |movie|
  Movie.create!(movie)
end

# Criar reviews
reviews_data = [
  { 
    movie: created_movies[0], 
    user: created_users[0], 
    title: 'Simplesmente Mágico!',      # ← TÍTULO
    rating: 5, 
    content: 'Filme incrível! Adorei a animação e as músicas.' 
  },
  { 
    movie: created_movies[0], 
    user: created_users[1], 
    title: 'Diversão para toda família',  # ← TÍTULO
    rating: 4, 
    content: 'Muito bom para crianças, diversão garantida.' 
  },
  { 
    movie: created_movies[1], 
    user: created_users[0], 
    title: 'Clássico atemporal',          # ← TÍTULO
    rating: 5, 
    content: 'Clássico da ficção científica! Arnold é demais.' 
  },
  { 
    movie: created_movies[2], 
    user: created_users[2], 
    title: 'Romance perfeito',            # ← TÍTULO
    rating: 4, 
    content: 'Comédia romântica perfeita, muito engraçado.' 
  }
]

reviews_data.each do |review_data|
  Review.create!(review_data)
end

puts "Criados:"
puts "- #{User.count} usuários"
puts "- #{Movie.count} filmes"
puts "- #{Review.count} críticas"