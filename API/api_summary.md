# API Summary

## What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) is a standardized way for two software applications to communicate and exchange data over the internet using standard web protocols like HTTP.

## HTTP Status Codes Observed

| Code | Meaning | Where I saw it |
|------|---------|----------------|
| 200 | OK: the request succeeded and the server sent back the data | `https://api.github.com/users/Sahil00096` |
| 404 | Not Found: the requested resource does not exist | `https://api.github.com/users/this-user-does-not-exist-98765` |

## jq Filter Used

Filter: `jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

| Part | What it does |
|------|--------------|
| `jq` | Command-line tool that reads and transforms JSON |
| `'...'` | Single quotes stop the shell from interpreting the filter |
| `{ }` | Builds a new, smaller JSON object from the input |
| `name:` `repos:` `followers:` `joined:` | The key names in the output, which I chose |
| `.name` `.public_repos` `.followers` `.created_at` | Fields to read from the GitHub profile JSON (`.` means the input) |

I also used `jq length` on `sample_posts.json`, which counts the items in the array. It printed 100.
