class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    if current_user&.access_token.present?
      github_service = GithubService.new(current_user)
      @pull_requests = github_service.user_pull_requests
    else
      @pull_requests = []
    end
  end
end
