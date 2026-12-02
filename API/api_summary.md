
# API Interaction Summary

## 1. What is a REST API?

A REST API is a way for different applications to communicate with each other over the internet using HTTP requests. It allows applications to retrieve, send, update, or delete data from a server. REST APIs commonly exchange data in JSON format.

## 2. HTTP Status Codes

- **200 OK:** Indicates that the request was successful and the server returned the requested data.
- **404 Not Found:** Indicates that the requested resource or URL could not be found on the server.

The GitHub and JSONPlaceholder API requests were successfully completed.

## 3. GitHub API Profile Data

**GitHub Username:** erina08-khan

| Field | Retrieved Value |
|---|---|
| Name | Erina T. Khan |
| Public Repositories | 7 |
| Followers | 0 |
| Account Created | 2026-10-07 |

## 4. JSONPlaceholder API

- **API Endpoint:** https://jsonplaceholder.typicode.com/posts
- **Total Posts Retrieved:** 100
- **Saved File:** API/sample_posts.json

## 5. jq Filter Explanation

Command used:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

Explanation:

- `cat`: Reads the JSON file.
- `|`: Passes the output to the next command.
- `jq`: Processes and extracts JSON data.
- `.name`: Extracts the user's name.
- `.public_repos`: Extracts the number of public repositories.
- `.followers`: Extracts the follower count.
- `.created_at`: Extracts the GitHub account creation date.

## 6. Conclusion

Successfully retrieved GitHub profile information and JSONPlaceholder posts using curl. Used jq to extract specific profile fields and analyse JSON data. Saved all API responses inside the API directory.
