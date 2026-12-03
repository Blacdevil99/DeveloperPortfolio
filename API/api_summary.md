# REST API Interaction

## What is a REST API?

A REST API gives a program URLs for resources such as user profiles or posts. A client sends an HTTP request such as `GET`, and the server replies with a status code and, usually, data such as JSON.

## Endpoints and HTTP responses

| Request | Meaning | Saved response |
| --- | --- | --- |
| `GET https://api.github.com/users/Blacdevil99` | `200 OK` indicates the profile was retrieved. | [GitHub profile JSON](github_profile.json) |
| `GET https://jsonplaceholder.typicode.com/posts` | `200 OK` indicates the example posts were retrieved. | [100 sample posts](sample_posts.json) |
| `GET https://jsonplaceholder.typicode.com/posts/999999` | `404 Not Found` indicates that post ID is missing. | Run the status check below. |

The saved API responses were retrieved from the public endpoints during preparation. GitHub counts can change. JSONPlaceholder provides synthetic example data for testing.

## Fetch and inspect the responses

Run these commands from the repository root. The status checks print only the number returned by the server. Temporary files keep failed downloads from replacing the saved responses.

```bash
curl -fsSL https://api.github.com/users/Blacdevil99 -o API/github_profile.json.tmp && mv API/github_profile.json.tmp API/github_profile.json
curl -fsSL https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json.tmp && mv API/sample_posts.json.tmp API/sample_posts.json
curl -sSL -o /dev/null -w '%{http_code}\n' https://jsonplaceholder.typicode.com/posts
curl -sSL -o /dev/null -w '%{http_code}\n' https://jsonplaceholder.typicode.com/posts/999999
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
jq length API/sample_posts.json
python3 API/analyze_api.py
```

The `jq` filter creates an object with four fields. `.name` reads the display name, `.public_repos` becomes `repos`, `.followers` gives the follower count, and `.created_at` becomes `joined`. `jq length` counts items in the posts array. The Python script reads the same two files and also counts the posts per author.

References: [GitHub REST API user endpoints](https://docs.github.com/en/rest/users/users#get-a-user) · [JSONPlaceholder guide](https://jsonplaceholder.typicode.com/guide/)
