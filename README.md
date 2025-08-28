# GitHub Repository Read Access Lister

This script uses the GitHub API to list all users who have **read access** to a specified GitHub repository.

## Features

- Authenticates with GitHub using a **personal access token (PAT)**.
- Lists collaborators with **pull/read access** to a specific repository.
- Uses `curl` and `jq` for API communication and JSON parsing.

## Requirements

- **bash** (Linux/Mac)
- **curl**
- **jq**
- A GitHub **username** and **personal access token (PAT)**
- GitHub repository owner and name

## Setup

1. **Clone the repository** or place the script in your desired working directory.

2. **Install dependencies** (if not already available):

   ```bash
   sudo apt-get install jq curl

3. Set environment variables for authentication:

export username="your_github_username"
export token="your_personal_access_token"

## Note:- Keep your PAT secure and never commit it to source control.

## Usage

Run the script with the repository owner and repository name as arguments:
./list-users.sh <repo_owner> <repo_name>

Example:

./list-users.sh octocat Hello-World

## Output:-

1. Displays the list of users with read (pull) access to the specified repository.

2. Informs you if no users with read access are found.
