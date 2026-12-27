# weaviate-api

An unofficial interface for the Weaviate API. Not affiliated with or endorsed by Weaviate.

An unofficial interface for the Weaviate REST API.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/weaviate-api", branch: "main")`
- `.product(name: "Weaviate", package: "weaviate-api")`
- `.product(name: "Weaviate HTTP Client", package: "weaviate-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Weaviate Test Support", package: "weaviate-api")`

## Products

- `Weaviate` (library)
- `Weaviate HTTP Client` (library)
- `Weaviate Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `WeaviateContracts.API`

- `get()`: `GET /v1`

### `WeaviateContracts.API.Aggregate`

- `run(collection:_:)`: `POST /v1/aggregate/{collection}`

### `WeaviateContracts.API.Aliases`

- `list(_:)`: `GET /v1/aliases`
- `create(_:)`: `POST /v1/aliases`
- `get(aliasName:)`: `GET /v1/aliases/{aliasName}`
- `replace(aliasName:_:)`: `PUT /v1/aliases/{aliasName}`
- `delete(aliasName:)`: `DELETE /v1/aliases/{aliasName}`

### `WeaviateContracts.API.Authz.Groups`

- `assign(id:_:)`: `POST /v1/authz/groups/{id}/assign`
- `revoke(id:_:)`: `POST /v1/authz/groups/{id}/revoke`
- `list(groupType:)`: `GET /v1/authz/groups/{groupType}`

### `WeaviateContracts.API.Authz.Groups.Roles`

- `list(id:groupType:_:)`: `GET /v1/authz/groups/{id}/roles/{groupType}`

### `WeaviateContracts.API.Authz.Roles`

- `list()`: `GET /v1/authz/roles`
- `create(_:)`: `POST /v1/authz/roles`
- `addPermissions(id:_:)`: `POST /v1/authz/roles/{id}/add-permissions`
- `removePermissions(id:_:)`: `POST /v1/authz/roles/{id}/remove-permissions`
- `get(id:)`: `GET /v1/authz/roles/{id}`
- `delete(id:)`: `DELETE /v1/authz/roles/{id}`
- `hasPermission(id:_:)`: `POST /v1/authz/roles/{id}/has-permission`

### `WeaviateContracts.API.Authz.Roles.GroupAssignments`

- `list(id:)`: `GET /v1/authz/roles/{id}/group-assignments`

### `WeaviateContracts.API.Authz.Roles.UserAssignments`

- `list(id:)`: `GET /v1/authz/roles/{id}/user-assignments`

### `WeaviateContracts.API.Authz.Roles.Users`

- `list(id:)`: `GET /v1/authz/roles/{id}/users`

### `WeaviateContracts.API.Authz.Users`

- `assign(id:_:)`: `POST /v1/authz/users/{id}/assign`
- `revoke(id:_:)`: `POST /v1/authz/users/{id}/revoke`

### `WeaviateContracts.API.Authz.Users.Roles`

- `list(id:)`: `GET /v1/authz/users/{id}/roles`
- `list(id:userType:_:)`: `GET /v1/authz/users/{id}/roles/{userType}`

### `WeaviateContracts.API.Backups`

- `list(backend:_:)`: `GET /v1/backups/{backend}`
- `create(backend:_:)`: `POST /v1/backups/{backend}`
- `get(backend:id:_:)`: `GET /v1/backups/{backend}/{id}`
- `cancel(backend:id:_:)`: `DELETE /v1/backups/{backend}/{id}`

### `WeaviateContracts.API.Backups.Restore`

- `get(backend:id:_:)`: `GET /v1/backups/{backend}/{id}/restore`
- `create(backend:id:_:)`: `POST /v1/backups/{backend}/{id}/restore`
- `cancel(backend:id:_:)`: `DELETE /v1/backups/{backend}/{id}/restore`

### `WeaviateContracts.API.Batch.Objects`

- `create(_:_:)`: `POST /v1/batch/objects`
- `delete(_:_:)`: `DELETE /v1/batch/objects`

### `WeaviateContracts.API.Batch.References`

- `create(_:_:)`: `POST /v1/batch/references`

### `WeaviateContracts.API.Classifications`

- `create(_:)`: `POST /v1/classifications/`
- `get(id:)`: `GET /v1/classifications/{id}`

### `WeaviateContracts.API.Cluster.Statistics`

- `get()`: `GET /v1/cluster/statistics`

### `WeaviateContracts.API.Experimental.ExportDbUsers`

- `create()`: `POST /v1/experimental/export-db-users`

### `WeaviateContracts.API.Experimental.ImportDbUsers`

- `create(_:)`: `POST /v1/experimental/import-db-users`

### `WeaviateContracts.API.Export`

- `create(backend:_:)`: `POST /v1/export/{backend}`
- `get(backend:id:)`: `GET /v1/export/{backend}/{id}`
- `cancel(backend:id:)`: `DELETE /v1/export/{backend}/{id}`

### `WeaviateContracts.API.Graphql`

- `create(_:)`: `POST /v1/graphql`

### `WeaviateContracts.API.Graphql.Batch`

- `create(_:)`: `POST /v1/graphql/batch`

### `WeaviateContracts.API.Mcp`

- `create(_:)`: `POST /v1/mcp`
- `delete()`: `DELETE /v1/mcp`

### `WeaviateContracts.API.Meta`

- `get()`: `GET /v1/meta`

### `WeaviateContracts.API.Namespaces`

- `list()`: `GET /v1/namespaces`
- `get(namespaceId:)`: `GET /v1/namespaces/{namespaceId}`
- `create(namespaceId:_:)`: `POST /v1/namespaces/{namespaceId}`
- `update(namespaceId:_:)`: `PUT /v1/namespaces/{namespaceId}`
- `delete(namespaceId:)`: `DELETE /v1/namespaces/{namespaceId}`
- `suspend(namespaceId:)`: `POST /v1/namespaces/{namespaceId}/suspend`
- `resume(namespaceId:)`: `POST /v1/namespaces/{namespaceId}/resume`

### `WeaviateContracts.API.Nodes`

- `get(_:)`: `GET /v1/nodes`
- `get(className:_:)`: `GET /v1/nodes/{className}`

### `WeaviateContracts.API.Objects`

- `list(_:)`: `GET /v1/objects`
- `create(_:_:)`: `POST /v1/objects`
- `get(id:_:)`: `GET /v1/objects/{id}`
- `replace(id:_:_:)`: `PUT /v1/objects/{id}`
- `update(id:_:_:)`: `PATCH /v1/objects/{id}`
- `delete(id:_:)`: `DELETE /v1/objects/{id}`
- `head(id:)`: `HEAD /v1/objects/{id}`
- `get(className:id:_:)`: `GET /v1/objects/{className}/{id}`
- `replace(className:id:_:_:)`: `PUT /v1/objects/{className}/{id}`
- `update(className:id:_:_:)`: `PATCH /v1/objects/{className}/{id}`
- `delete(className:id:_:)`: `DELETE /v1/objects/{className}/{id}`
- `head(className:id:_:)`: `HEAD /v1/objects/{className}/{id}`

### `WeaviateContracts.API.Objects.References`

- `add(id:propertyName:_:_:)`: `POST /v1/objects/{id}/references/{propertyName}`
- `replace(id:propertyName:_:_:)`: `PUT /v1/objects/{id}/references/{propertyName}`
- `delete(id:propertyName:_:_:)`: `DELETE /v1/objects/{id}/references/{propertyName}`
- `add(className:id:propertyName:_:_:)`: `POST /v1/objects/{className}/{id}/references/{propertyName}`
- `replace(className:id:propertyName:_:_:)`: `PUT /v1/objects/{className}/{id}/references/{propertyName}`
- `delete(className:id:propertyName:_:_:)`: `DELETE /v1/objects/{className}/{id}/references/{propertyName}`

### `WeaviateContracts.API.Objects.Validate`

- `create(_:)`: `POST /v1/objects/validate`

### `WeaviateContracts.API.Replication.Rebalance`

- `get(_:)`: `GET /v1/replication/rebalance`
- `create(_:)`: `POST /v1/replication/rebalance`
- `delete()`: `DELETE /v1/replication/rebalance`

### `WeaviateContracts.API.Replication.Rebalance.Approve`

- `create()`: `POST /v1/replication/rebalance/approve`

### `WeaviateContracts.API.Replication.Rebalance.Stop`

- `create()`: `POST /v1/replication/rebalance/stop`

### `WeaviateContracts.API.Replication.Replicate`

- `create(_:)`: `POST /v1/replication/replicate`
- `delete()`: `DELETE /v1/replication/replicate`
- `get(id:_:)`: `GET /v1/replication/replicate/{id}`
- `delete(id:)`: `DELETE /v1/replication/replicate/{id}`
- `cancel(id:)`: `POST /v1/replication/replicate/{id}/cancel`

### `WeaviateContracts.API.Replication.Replicate.ForceDelete`

- `create(_:)`: `POST /v1/replication/replicate/force-delete`

### `WeaviateContracts.API.Replication.Replicate.List`

- `get(_:)`: `GET /v1/replication/replicate/list`

### `WeaviateContracts.API.Replication.Scale`

- `get(_:)`: `GET /v1/replication/scale`
- `create(_:)`: `POST /v1/replication/scale`

### `WeaviateContracts.API.Replication.ShardingState`

- `get(_:)`: `GET /v1/replication/sharding-state`

### `WeaviateContracts.API.Schema`

- `get(_:)`: `GET /v1/schema`
- `create(_:)`: `POST /v1/schema`
- `get(className:_:)`: `GET /v1/schema/{className}`
- `update(className:_:)`: `PUT /v1/schema/{className}`
- `delete(className:)`: `DELETE /v1/schema/{className}`

### `WeaviateContracts.API.Schema.Indexes`

- `get(className:)`: `GET /v1/schema/{className}/indexes`

### `WeaviateContracts.API.Schema.Properties`

- `create(className:_:)`: `POST /v1/schema/{className}/properties`
- `tokenize(className:propertyName:_:)`: `POST /v1/schema/{className}/properties/{propertyName}/tokenize`

### `WeaviateContracts.API.Schema.Properties.Index`

- `upsert(className:propertyName:indexName:_:_:)`: `PUT /v1/schema/{className}/properties/{propertyName}/index/{indexName}`
- `delete(className:propertyName:indexName:)`: `DELETE /v1/schema/{className}/properties/{propertyName}/index/{indexName}`
- `rebuild(className:propertyName:indexName:_:)`: `POST /v1/schema/{className}/properties/{propertyName}/index/{indexName}/rebuild`
- `cancel(className:propertyName:indexName:)`: `POST /v1/schema/{className}/properties/{propertyName}/index/{indexName}/cancel`

### `WeaviateContracts.API.Schema.Shards`

- `list(className:_:)`: `GET /v1/schema/{className}/shards`
- `update(className:shardName:_:)`: `PUT /v1/schema/{className}/shards/{shardName}`

### `WeaviateContracts.API.Schema.Tenants`

- `list(className:_:)`: `GET /v1/schema/{className}/tenants`
- `create(className:_:)`: `POST /v1/schema/{className}/tenants`
- `update(className:_:)`: `PUT /v1/schema/{className}/tenants`
- `delete(className:_:)`: `DELETE /v1/schema/{className}/tenants`
- `get(className:tenantName:_:)`: `GET /v1/schema/{className}/tenants/{tenantName}`
- `head(className:tenantName:_:)`: `HEAD /v1/schema/{className}/tenants/{tenantName}`

### `WeaviateContracts.API.Schema.Vectors.Index`

- `delete(className:vectorIndexName:)`: `DELETE /v1/schema/{className}/vectors/{vectorIndexName}/index`

### `WeaviateContracts.API.Search`

- `bm25(collection:_:)`: `POST /v1/search/{collection}/bm25`
- `hybrid(collection:_:)`: `POST /v1/search/{collection}/hybrid`
- `nearObject(collection:_:)`: `POST /v1/search/{collection}/near-object`
- `nearText(collection:_:)`: `POST /v1/search/{collection}/near-text`
- `nearVector(collection:_:)`: `POST /v1/search/{collection}/near-vector`

### `WeaviateContracts.API.Tasks`

- `get()`: `GET /v1/tasks`

### `WeaviateContracts.API.Tokenize`

- `create(_:)`: `POST /v1/tokenize`

### `WeaviateContracts.API.Users.Db`

- `list(_:)`: `GET /v1/users/db`
- `get(userId:_:)`: `GET /v1/users/db/{userId}`
- `create(userId:_:)`: `POST /v1/users/db/{userId}`
- `delete(userId:)`: `DELETE /v1/users/db/{userId}`
- `rotateKey(userId:)`: `POST /v1/users/db/{userId}/rotate-key`
- `activate(userId:)`: `POST /v1/users/db/{userId}/activate`
- `deactivate(userId:_:)`: `POST /v1/users/db/{userId}/deactivate`

### `WeaviateContracts.API.Users.Db.Expiration`

- `set(userId:_:)`: `PUT /v1/users/db/{userId}/expiration`

### `WeaviateContracts.API.Users.OwnInfo`

- `get()`: `GET /v1/users/own-info`

### `WeaviateContracts.API.WellKnown.Live`

- `get()`: `GET /v1/.well-known/live`

### `WeaviateContracts.API.WellKnown.OpenidConfiguration`

- `get()`: `GET /v1/.well-known/openid-configuration`

### `WeaviateContracts.API.WellKnown.Ready`

- `get()`: `GET /v1/.well-known/ready`

## Laws

- `Weaviate.API.Laws.reads(_:)`

## Left out

- The JSON-RPC protocol of `/mcp` and its server-sent replies: the call takes and gives a JSON object.
- The gRPC API, which the description does not state.

## Notice

`Tests/Fixtures/schema.json` is Weaviate's description of its REST API, 131 operations, unchanged, under the
BSD 3-Clause License in `Tests/Fixtures/LICENSE`. This package is independent of Weaviate. It is written from
that file with `swift run -c release --traits Generator "Weaviate Generator" generate --description Tests/Fixtures/schema.json`.
