#!/bin/bash

GITHUB_USERNAME="github_username"
GITHUB_TOKEN="use_your_github_token" 

repoName=$1
while [ -z "$repoName" ]; do
  echo "Provide a repository name"
  read -r -p "Repository name: " repoName
done

git init
git add .
git commit -m "First commit"

RESPONSE=$(curl -s -u "$GITHUB_USERNAME:$GITHUB_TOKEN" https://api.github.com/user/repos \
  -d "{\"name\":\"$repoName\",\"private\":false}")

echo "$RESPONSE" | jq

GIT_URL=$(echo "$RESPONSE" | jq -r '.clone_url')  

if [ "$GIT_URL" = "null" ] || [ -z "$GIT_URL" ]; then
  echo "❌ Failed to create GitHub repository. Check token and username."
  exit 1
fi

git branch -M main