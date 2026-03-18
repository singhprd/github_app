# README

This README would normally document whatever steps are necessary to get the
application up and running.

## GitHub OAuth Setup

This application uses Devise with GitHub OAuth for authentication.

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

3. **Usage:**
   - Sign in with GitHub: `/users/auth/github`
   - The callback will be handled at: `/users/auth/github/callback`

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
