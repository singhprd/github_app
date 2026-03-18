class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :omniauthable, omniauth_providers: [:github]

  def self.from_omniauth(auth)
    where(provider: auth.provider, uid: auth.uid).first_or_create do |user|
      user.email = auth.info.email
      user.password = Devise.friendly_token[0, 20]
      user.access_token = auth.credentials.token
    end.tap do |user|
      user.update(access_token: auth.credentials.token) if user.access_token != auth.credentials.token
    end
  end

  def github_client
    @github_client ||= Octokit::Client.new(access_token: access_token)
  end
end
