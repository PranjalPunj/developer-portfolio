\# API Interaction Summary



\## What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) is a standardized way for two software applications to communicate over the internet using standard HTTP methods like GET, POST, PUT, and DELETE. It allows a client to request or send data to a server, which typically responds with structured data formats like JSON.



\## HTTP Status Codes Observed

\- \*\*200 OK:\*\* Indicates that the HTTP request succeeded and the server returned the requested data properly (e.g., fetching an existing GitHub user profile or JSONPlaceholder posts).

\- \*\*404 Not Found:\*\* Indicates that the server could not find the requested resource at the given URL (e.g., querying a misspelled GitHub username or invalid endpoint).



\## jq Filter Breakdown

Filter used: `{name: .name, repos: .public\_repos, followers: .followers, joined: .created\_at}`



\- `{ ... }`: Constructs a new JSON object containing only the specified key-value pairs.

\- `name: .name`: Creates a new key called `name` and assigns it the value from the `.name` field of the input JSON.

\- `repos: .public\_repos`: Renames the `.public\_repos` field from the GitHub API response to `repos`.

\- `followers: .followers`: Extracts the `.followers` count into the `followers` key.

\- `joined: .created\_at`: Renames the account creation timestamp `.created\_at` to `joined`.

