# API Summary

## What is a REST API?
A REST API is an interface that lets applications communicate over HTTP using standard requests and structured data formats like JSON. A client sends a request to a URL endpoint, and the server returns the requested resource or status information. This makes it easy for scripts and web apps to read or update data from external services.

## HTTP Status Codes Observed
- **200 (OK):** The request succeeded and the server returned the expected response data.
- **404 (Not Found):** The requested resource or endpoint URL could not be found on the server.

## jq Filter Explanation
Filter used:
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
- `{...}` builds a new JSON object with custom output keys.
- `name:.name` maps the JSON `name` field to `name`.
- `repos:.public_repos` maps `public_repos` to `repos`.
- `followers:.followers` maps `followers` to `followers`.
- `joined:.created_at` maps `created_at` to `joined`.
