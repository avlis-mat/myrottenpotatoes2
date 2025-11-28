class User < ApplicationRecord
    #criptografia de senhas
    has_secure_password

    #relação de usuários e avaliações
    has_many :reviews, dependent: :destroy

    #validações
    validates :username, presence: true, uniqueness: true
    validates :email, presence: true, uniqueness: true,
                format: { with: URI::MailTo::EMAIL_REGEXP}
    validates :password, length: { minimum: 6 }, if: :password_required?

    private

    def password_required?
        password_digest.blank? || password.present?
    end
end
