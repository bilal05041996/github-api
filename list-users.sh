#!/bin/bash

#Github API URL
API_URL="https://api.github.com"

#Github username and personal access token
USERNAME=$username
TOKEN=$token

#User and Repository information
REPO_OWNER=$1
REPO_NAME=$2

if [[ -z "$USERNAME" || -z "$TOKEN" ]]; then
    echo "Error: USERNAME and TOKEN must be set as environment variables."
    exit 1
fi


#Function to make a GET Request to the Github API
function github_api_get
{
	local endpoint="$1"
	local url="${API_URL}/${endpoint}"

	#Sends a GET request to the Github API with documentation
	curl -s -u "${USERNAME}:${TOKEN}" "$url"

}

#Function to list users with read access to the repository
function list_users_with_read_access
{
	local endpoint="repos/${REPO_OWNER}/${REPO_NAME}/collaborators"

	#Fetch the list of collaborators on the repository
	collaborators="$(github_api_get "$endpoint" | jq -r '.[] | select(.permissions.pull == true) | .login')"

	#Display the list of collaborators with read access
	if [[ -z "$collaborators" ]]; then
		echo "No user with read access found for ${REPO_OWNER}/${REPO_NAME}."
	else
		echo "User with read access found for ${REPO_OWNER}/${REPO_NAME}."
		echo "$collaborators"
	fi

}

#Main script

echo "Listing user with read access to ${REPO_OWNER}/${REPO_NAME}"
list_users_with_read_access

