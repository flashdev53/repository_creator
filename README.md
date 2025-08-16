# Repository Creator  

A simple Bash script to automate the process of creating a new GitHub repository directly from your terminal.  
It initializes a local Git repo, makes the first commit, creates the remote repository via the GitHub API, and links them together.  

---

#  Features  
- Create a new GitHub repository from the command line.  
- Initialize a local repository with a first commit.  
- Automatically set up remote origin.  

---

# Installation  
Clone this repo and make the script executable:  

```bash
git clone https://github.com/flashdev53/repository_creator.git
cd repository_creator
chmod +x RepoCreator.sh
```
# Usage
Run the script with a repository name:

```bash
./RepoCreator.sh my-new-repo
```
If no name is provided, the script will prompt you:

```bash
./RepoCreator.sh
# Output:
# Provide a repository name
# Repository name: my-new-repo
```
# Authentication Setup
To use the GitHub API, set your credentials inside the script:

```bash
GITHUB_USERNAME="your_github_username"
GITHUB_TOKEN="your_personal_access_token"
```
(Preferred) Or, export them as environment variables in your shell:

```bash
export GITHUB_USERNAME="your_github_username"
export GITHUB_TOKEN="your_personal_access_token"
```
# Contributing
Pull requests are welcome!
If you’d like to add features (like branch customization, repo descriptions, or private repo support), open an issue first.