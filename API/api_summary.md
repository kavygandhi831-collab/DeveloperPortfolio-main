
# API Interaction Summary

## 1. What is a REST API?

A REST API is an interface that allows different applications to communicate with each other over the internet using HTTP methods. It allows users to request, send, update, and retrieve data from servers in a structured format, commonly JSON.

## 2. HTTP Status Codes

- **200 OK:** The request was successful, and the server returned the requested data.
- **404 Not Found:** The requested resource could not be found on the server.

## 3. jq Filter Used

Command:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

Explanation:

- `name:.name` extracts the GitHub user's name.
- `repos:.public_repos` extracts the number of public repositories.
- `followers:.followers` extracts the follower count.
- `joined:.created_at` extracts the account creation date.
- `jq` processes and formats JSON data.
