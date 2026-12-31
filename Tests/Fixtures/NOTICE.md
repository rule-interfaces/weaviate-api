# Notice

`schema.json` in this folder is Weaviate's description of the REST API of Weaviate, copied from
https://github.com/weaviate/weaviate, where it is `openapi-specs/schema.json`. The weekly update (`.github/workflows/update.yml`) copies it
again from the `main` branch, by the address in `source.json`, so the file's history says when each copy was made.
`main` can describe what no release of Weaviate has yet. It is licensed under the BSD 3-Clause License, the text of
which is in `LICENSE`, unchanged from `LICENSE-BSD` there; the update stops when that text changes. This package is
independent of Weaviate, which does not endorse it.

The file was not changed by us.

## Corrections

The generator reads the description with the corrections of `profile.json`. Each follows the server's own code in the
same repository at tag `v1.41.3`.

| Correction | Source |
|---|---|
| `POST /mcp` takes a JSON object and gives one | `adapters/handlers/mcp` |
| `apikey` of a user's key and `secureHash` of a credential are secrets | `openapi-specs/schema.json`, their own words |
