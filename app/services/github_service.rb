# frozen_string_literal: true

class GithubService
  def initialize(user)
    @user = user
    @client = user.github_client
  end

  def user_pull_requests
    search_query = "is:pr author:#{github_username}"

    results = @client.search_issues(search_query, sort: 'updated', order: 'desc', per_page: 4)

    results.items.map do |pr|
      {
        id: pr.id,
        number: pr.number,
        title: pr.title,
        state: pr.state,
        repository: pr.repository_url.split('/').last(2).join('/'),
        html_url: pr.html_url,
        created_at: pr.created_at,
        updated_at: pr.updated_at,
        user: pr.user.login,
        labels: pr.labels.map(&:name)
      }
    end
  rescue Octokit::Error => e
    Rails.logger.error "GitHub API Error: #{e.message}"
    []
  end

  private

  def github_username
    @github_username ||= @client.user.login
  end
end
