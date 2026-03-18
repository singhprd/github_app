# README

This README would normally document whatever steps are necessary to get the
application up and running.

## GitHub OAuth Setup

This application uses Devise with GitHub OAuth for authentication and the GitHub API to fetch user pull requests.

### Configuration Steps:

1. **Create a GitHub OAuth App:**
   - Go to https://github.com/settings/developers
   - Click "New OAuth App"
   - Set Homepage URL: `http://localhost:3000` (or your production URL)
   - Set Authorization callback URL: `http://localhost:3000/users/auth/github/callback`
   - Note your Client ID and Client Secret

2. **Configure Environment Variables:**
   - Copy `.env.example` to `.env`
   - Add your GitHub credentials:
     ```
     GITHUB_CLIENT_ID=your_client_id
     GITHUB_CLIENT_SECRET=your_client_secret
     ```

3. **Run Database Migrations:**
   ```bash
   rails db:migrate
   ```

4. **Start the Application:**
   ```bash
   rails server
   ```

5. **Usage:**
   - Visit the root path `/` to see the dashboard
   - Click "Sign in with GitHub" to authenticate
   - After signing in, your pull requests will be displayed automatically
   - The application requests these GitHub scopes:
     - `user:email` - to access your email
     - `read:user` - to read user profile data
     - `repo` - to access your repositories and pull requests

### Features:

- **GitHub Authentication:** Secure OAuth-based sign-in
- **Pull Requests Dashboard:** View all your GitHub pull requests across all repositories
- **Real-time Data:** Fetches current data from GitHub API on each page load
- **Pull Request Details:** Shows title, state, repository, labels, and timestamps

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...
