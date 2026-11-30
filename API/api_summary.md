# API Interaction Summary — CSE103 Capstone, Question 3

## What is a REST API?

A REST API is a way for two programs to talk to each other over the web using
standard HTTP requests. The server exposes resources (such as a GitHub user
profile or a list of blog posts) at URLs, and the client asks for them with a
request and receives the data back, usually as JSON. Each resource has its own
URL, and the HTTP method (GET, POST, and so on) says what the client wants to
do with it.

## HTTP status codes observed

- **200 OK** — the request succeeded and the server returned the data asked
  for. Both of my fetches returned 200: `GET https://api.github.com/users/VedantBhardwaj129`
  and `GET https://jsonplaceholder.typicode.com/posts`.
- **404 Not Found** — the server could not find the resource at the requested
  URL. I verified this by requesting a made-up endpoint
  (`https://api.github.com/users/VedantBhardwaj129/nonexistent-endpoint-xyz`
  and `https://jsonplaceholder.typicode.com/posts/9999`); both returned 404,
  which means the resource does not exist.

## Files in this folder

- `github_profile.json` — real response from the GitHub Users API for
  `VedantBhardwaj129`, fetched with:
  `curl https://api.github.com/users/VedantBhardwaj129 > API/github_profile.json`
- `sample_posts.json` — real response from JSONPlaceholder (100 posts),
  fetched with:
  `curl https://jsonplaceholder.typicode.com/posts > API/sample_posts.json`

## The jq filter used

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

What each part does:

| Part | Meaning |
|---|---|
| `cat API/github_profile.json` | Reads the saved JSON file and sends it to the next command |
| `\|` | Pipes the JSON into `jq` |
| `jq` | A command-line JSON processor |
| `{...}` | Builds a new JSON object with only the fields listed |
| `name:.name` | Takes the `.name` field from the profile and calls it `name` |
| `repos:.public_repos` | Takes the `.public_repos` field and calls it `repos` |
| `followers:.followers` | Takes the `.followers` field and calls it `followers` |
| `joined:.created_at` | Takes the `.created_at` field (account creation date) and calls it `joined` |

Result of running the filter on the fetched profile:

```json
{
  "name": null,
  "repos": 3,
  "followers": 0,
  "joined": "2026-09-21T13:23:30Z"
}
```

Note: `name` is `null` because no display name is set on the GitHub profile;
the username is `VedantBhardwaj129`. The account has 3 public repositories
and 0 followers, and was created on 21 September 2026.

Checking the posts file:

```bash
cat API/sample_posts.json | jq length
# Output: 100
```

`jq length` counts the number of items in the JSON array — the
JSONPlaceholder `/posts` endpoint returns 100 sample posts.
