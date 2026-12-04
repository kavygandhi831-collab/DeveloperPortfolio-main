import requests
import json

username = input("Enter GitHub username: ")

url = f"https://api.github.com/users/{username}/repos"

response = requests.get(url)

if response.status_code == 200:
    repositories = response.json()

    print("\n===== GITHUB REPOSITORY REPORT =====")

    for repo in repositories:
        print("\nRepository Name:", repo["name"])
        print("Description:", repo["description"])
        print("Stars:", repo["stargazers_count"])
        print("Language:", repo["language"])
        print("URL:", repo["html_url"])

else:
    print("Error fetching GitHub data.")
    print("Status Code:", response.status_code)
