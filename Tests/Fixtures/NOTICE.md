# Notice

`schema.json` in this folder is Weaviate's description of the REST API of Weaviate, copied from
https://github.com/weaviate/weaviate at tag `v1.41.3`, commit `1f4003d784f4902ad66c5a800a6ce8d7064ddaae`
(committed 10 December 2026), where it is `openapi-specs/schema.json`. It was copied on 27 December 2026.
It is licensed under the BSD 3-Clause License, the text of which is in `LICENSE`, unchanged from that commit,
where it is `LICENSE-BSD`. This package is independent of Weaviate, which does not endorse it.

The file was not changed: it is byte-identical to the one at that commit.

## Corrections

The generator reads the description with the corrections of `profile.json`. Each follows the server's own code in the
same repository at the same commit.

| Correction | Source |
|---|---|
| `POST /mcp` takes a JSON object and gives one | `adapters/handlers/mcp` |
| `apikey` of a user's key and `secureHash` of a credential are secrets | `openapi-specs/schema.json`, their own words |
