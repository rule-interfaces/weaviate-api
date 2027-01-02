# weaviate-api

An unofficial interface for the Weaviate API. Not affiliated with or endorsed by Weaviate.

An unofficial interface for the Weaviate REST API.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/weaviate-api", branch: "main")`
- `.product(name: "Weaviate", package: "weaviate-api")`
- `.product(name: "Weaviate HTTP Client", package: "weaviate-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Weaviate Test Support", package: "weaviate-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

The package is written from `Tests/Fixtures/schema.json` with `swift run -c release --traits Generator "Weaviate Generator" generate --description Tests/Fixtures/schema.json`.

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

## Interface

### Weaviate

- `Weaviate.API` (typealias)
- `Weaviate.Joined` (struct)
- `Weaviate.Joined.Fields` (struct)
- `Weaviate.Joined.Fields.Buffer` (typealias)
- `Weaviate.Joined.Fields.Failure` (typealias)
- `Weaviate.Joined.Fields.Input` (typealias)
- `Weaviate.Joined.Fields.Output` (typealias)
- `Weaviate.Key` (struct)
- `Weaviate.Path` (struct)
- `Weaviate.Path.Aggregate` (struct)
- `Weaviate.Path.Aggregate.Item` (struct)
- `Weaviate.Path.Alias` (struct)
- `Weaviate.Path.Aliases` (struct)
- `Weaviate.Path.Authz` (struct)
- `Weaviate.Path.Authz.Groups` (struct)
- `Weaviate.Path.Authz.Groups.Item` (struct)
- `Weaviate.Path.Authz.Groups.Item.GroupType` (struct)
- `Weaviate.Path.Authz.Groups.Item.Roles` (struct)
- `Weaviate.Path.Authz.GroupsOfType` (struct)
- `Weaviate.Path.Authz.Roles` (struct)
- `Weaviate.Path.Authz.Roles.Item` (struct)
- `Weaviate.Path.Authz.Roles.Item.GroupAssignments` (struct)
- `Weaviate.Path.Authz.Roles.Item.UserAssignments` (struct)
- `Weaviate.Path.Authz.Roles.Item.Users` (struct)
- `Weaviate.Path.Authz.Users` (struct)
- `Weaviate.Path.Authz.Users.Item` (struct)
- `Weaviate.Path.Authz.Users.Item.Roles` (struct)
- `Weaviate.Path.Authz.Users.Item.UserType` (struct)
- `Weaviate.Path.Backups` (struct)
- `Weaviate.Path.Backups.Item` (struct)
- `Weaviate.Path.Backups.Item.Restore` (struct)
- `Weaviate.Path.Backups.ItemStep` (struct)
- `Weaviate.Path.Batch` (struct)
- `Weaviate.Path.Batch.Objects` (struct)
- `Weaviate.Path.Batch.References` (struct)
- `Weaviate.Path.Classifications` (struct)
- `Weaviate.Path.Classifications.Item` (struct)
- `Weaviate.Path.Cluster` (struct)
- `Weaviate.Path.Cluster.Statistics` (struct)
- `Weaviate.Path.Experimental` (struct)
- `Weaviate.Path.Experimental.ExportDbUsers` (struct)
- `Weaviate.Path.Experimental.ImportDbUsers` (struct)
- `Weaviate.Path.Export` (struct)
- `Weaviate.Path.Export.Item` (struct)
- `Weaviate.Path.Export.ItemStep` (struct)
- `Weaviate.Path.Graphql` (struct)
- `Weaviate.Path.Graphql.Batch` (struct)
- `Weaviate.Path.Mcp` (struct)
- `Weaviate.Path.Meta` (struct)
- `Weaviate.Path.Namespace` (struct)
- `Weaviate.Path.Namespaces` (struct)
- `Weaviate.Path.Nodes` (struct)
- `Weaviate.Path.Nodes.Item` (struct)
- `Weaviate.Path.Objects` (struct)
- `Weaviate.Path.Objects.Item` (struct)
- `Weaviate.Path.Objects.Item.Reference` (struct)
- `Weaviate.Path.Objects.Item.References` (struct)
- `Weaviate.Path.Objects.ItemStep` (struct)
- `Weaviate.Path.Objects.ItemStep.Reference` (struct)
- `Weaviate.Path.Objects.ItemStep.References` (struct)
- `Weaviate.Path.Objects.Validate` (struct)
- `Weaviate.Path.Replication` (struct)
- `Weaviate.Path.Replication.Rebalance` (struct)
- `Weaviate.Path.Replication.Rebalance.Approve` (struct)
- `Weaviate.Path.Replication.Rebalance.Stop` (struct)
- `Weaviate.Path.Replication.Replicate` (struct)
- `Weaviate.Path.Replication.Replicate.ForceDelete` (struct)
- `Weaviate.Path.Replication.Replicate.Item` (struct)
- `Weaviate.Path.Replication.Replicate.List` (struct)
- `Weaviate.Path.Replication.Scale` (struct)
- `Weaviate.Path.Replication.ShardingState` (struct)
- `Weaviate.Path.Schema` (struct)
- `Weaviate.Path.Schema.Item` (struct)
- `Weaviate.Path.Schema.Item.Indexes` (struct)
- `Weaviate.Path.Schema.Item.Properties` (struct)
- `Weaviate.Path.Schema.Item.Property` (struct)
- `Weaviate.Path.Schema.Item.Property.Index` (struct)
- `Weaviate.Path.Schema.Item.Property.IndexStep` (struct)
- `Weaviate.Path.Schema.Item.Shard` (struct)
- `Weaviate.Path.Schema.Item.Shards` (struct)
- `Weaviate.Path.Schema.Item.Tenant` (struct)
- `Weaviate.Path.Schema.Item.Tenants` (struct)
- `Weaviate.Path.Schema.Item.VectorIndex` (struct)
- `Weaviate.Path.Schema.Item.VectorIndex.Index` (struct)
- `Weaviate.Path.Schema.Item.Vectors` (struct)
- `Weaviate.Path.Search` (struct)
- `Weaviate.Path.Search.Item` (struct)
- `Weaviate.Path.Tasks` (struct)
- `Weaviate.Path.Tokenize` (struct)
- `Weaviate.Path.Users` (struct)
- `Weaviate.Path.Users.Db` (struct)
- `Weaviate.Path.Users.OwnInfo` (struct)
- `Weaviate.Path.Users.User` (struct)
- `Weaviate.Path.Users.User.Expiration` (struct)
- `Weaviate.Path.WellKnown` (struct)
- `Weaviate.Path.WellKnown.Live` (struct)
- `Weaviate.Path.WellKnown.OpenidConfiguration` (struct)
- `Weaviate.Path.WellKnown.Ready` (struct)
- `WeaviateContracts` (enum)
- `WeaviateContracts.API` (struct)
- `WeaviateContracts.API.Aggregate` (struct)
- `WeaviateContracts.API.Aggregate.Interface` (protocol)
- `WeaviateContracts.API.Aggregate.Request` (enum)
- `WeaviateContracts.API.Aggregate.Request.Run` (struct)
- `WeaviateContracts.API.Aliases` (struct)
- `WeaviateContracts.API.Aliases.Interface` (protocol)
- `WeaviateContracts.API.Aliases.Request` (enum)
- `WeaviateContracts.API.Aliases.Request.Create` (struct)
- `WeaviateContracts.API.Aliases.Request.ListQuery` (struct)
- `WeaviateContracts.API.Aliases.Request.Replace` (struct)
- `WeaviateContracts.API.Authz` (struct)
- `WeaviateContracts.API.Authz.Groups` (struct)
- `WeaviateContracts.API.Authz.Groups.Interface` (protocol)
- `WeaviateContracts.API.Authz.Groups.Request` (enum)
- `WeaviateContracts.API.Authz.Groups.Request.Assign` (struct)
- `WeaviateContracts.API.Authz.Groups.Request.Revoke` (struct)
- `WeaviateContracts.API.Authz.Groups.Roles` (struct)
- `WeaviateContracts.API.Authz.Groups.Roles.Interface` (protocol)
- `WeaviateContracts.API.Authz.Groups.Roles.Request` (enum)
- `WeaviateContracts.API.Authz.Groups.Roles.Request.ListQuery` (struct)
- `WeaviateContracts.API.Authz.Interface` (protocol)
- `WeaviateContracts.API.Authz.Roles` (struct)
- `WeaviateContracts.API.Authz.Roles.GroupAssignments` (struct)
- `WeaviateContracts.API.Authz.Roles.GroupAssignments.Interface` (protocol)
- `WeaviateContracts.API.Authz.Roles.GroupAssignments.Reply` (enum)
- `WeaviateContracts.API.Authz.Roles.GroupAssignments.Reply.List` (struct)
- `WeaviateContracts.API.Authz.Roles.GroupAssignments.Reply.List.GroupType` (enum)
- `WeaviateContracts.API.Authz.Roles.Interface` (protocol)
- `WeaviateContracts.API.Authz.Roles.Request` (enum)
- `WeaviateContracts.API.Authz.Roles.Request.AddPermissions` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.Create` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Action` (enum)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Aliases` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Backups` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Collections` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Data` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Groups` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Namespaces` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Nodes` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Nodes.Verbosity` (enum)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Replicate` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Roles` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Roles.Scope` (enum)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Tenants` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.HasPermission.Users` (struct)
- `WeaviateContracts.API.Authz.Roles.Request.RemovePermissions` (struct)
- `WeaviateContracts.API.Authz.Roles.UserAssignments` (struct)
- `WeaviateContracts.API.Authz.Roles.UserAssignments.Interface` (protocol)
- `WeaviateContracts.API.Authz.Roles.UserAssignments.Reply` (enum)
- `WeaviateContracts.API.Authz.Roles.UserAssignments.Reply.List` (struct)
- `WeaviateContracts.API.Authz.Roles.UserAssignments.Reply.List.UserType` (enum)
- `WeaviateContracts.API.Authz.Roles.Users` (struct)
- `WeaviateContracts.API.Authz.Roles.Users.Interface` (protocol)
- `WeaviateContracts.API.Authz.Users` (struct)
- `WeaviateContracts.API.Authz.Users.Interface` (protocol)
- `WeaviateContracts.API.Authz.Users.Request` (enum)
- `WeaviateContracts.API.Authz.Users.Request.Assign` (struct)
- `WeaviateContracts.API.Authz.Users.Request.Assign.UserType` (enum)
- `WeaviateContracts.API.Authz.Users.Request.Revoke` (struct)
- `WeaviateContracts.API.Authz.Users.Request.Revoke.UserType` (enum)
- `WeaviateContracts.API.Authz.Users.Roles` (struct)
- `WeaviateContracts.API.Authz.Users.Roles.Interface` (protocol)
- `WeaviateContracts.API.Authz.Users.Roles.Request` (enum)
- `WeaviateContracts.API.Authz.Users.Roles.Request.ListIdUserTypeQuery` (struct)
- `WeaviateContracts.API.Backups` (struct)
- `WeaviateContracts.API.Backups.Interface` (protocol)
- `WeaviateContracts.API.Backups.Reply` (enum)
- `WeaviateContracts.API.Backups.Reply.List` (struct)
- `WeaviateContracts.API.Backups.Reply.List.Status` (enum)
- `WeaviateContracts.API.Backups.Request` (enum)
- `WeaviateContracts.API.Backups.Request.CancelQuery` (struct)
- `WeaviateContracts.API.Backups.Request.Create` (struct)
- `WeaviateContracts.API.Backups.Request.GetQuery` (struct)
- `WeaviateContracts.API.Backups.Request.ListQuery` (struct)
- `WeaviateContracts.API.Backups.Request.ListQuery.Order` (enum)
- `WeaviateContracts.API.Backups.Restore` (struct)
- `WeaviateContracts.API.Backups.Restore.Interface` (protocol)
- `WeaviateContracts.API.Backups.Restore.Request` (enum)
- `WeaviateContracts.API.Backups.Restore.Request.CancelQuery` (struct)
- `WeaviateContracts.API.Backups.Restore.Request.Create` (struct)
- `WeaviateContracts.API.Backups.Restore.Request.GetQuery` (struct)
- `WeaviateContracts.API.Batch` (struct)
- `WeaviateContracts.API.Batch.Interface` (protocol)
- `WeaviateContracts.API.Batch.Objects` (struct)
- `WeaviateContracts.API.Batch.Objects.Interface` (protocol)
- `WeaviateContracts.API.Batch.Objects.Request` (enum)
- `WeaviateContracts.API.Batch.Objects.Request.Create` (struct)
- `WeaviateContracts.API.Batch.Objects.Request.Create.Fields` (enum)
- `WeaviateContracts.API.Batch.Objects.Request.CreateQuery` (struct)
- `WeaviateContracts.API.Batch.Objects.Request.Delete` (struct)
- `WeaviateContracts.API.Batch.Objects.Request.Delete.Match` (struct)
- `WeaviateContracts.API.Batch.Objects.Request.DeleteQuery` (struct)
- `WeaviateContracts.API.Batch.References` (struct)
- `WeaviateContracts.API.Batch.References.Interface` (protocol)
- `WeaviateContracts.API.Batch.References.Request` (enum)
- `WeaviateContracts.API.Batch.References.Request.CreateQuery` (struct)
- `WeaviateContracts.API.Classifications` (struct)
- `WeaviateContracts.API.Classifications.Interface` (protocol)
- `WeaviateContracts.API.Classifications.Request` (enum)
- `WeaviateContracts.API.Classifications.Request.Create` (struct)
- `WeaviateContracts.API.Classifications.Request.Create.Filters` (struct)
- `WeaviateContracts.API.Classifications.Request.Create.Status` (enum)
- `WeaviateContracts.API.Cluster` (struct)
- `WeaviateContracts.API.Cluster.Interface` (protocol)
- `WeaviateContracts.API.Cluster.Statistics` (struct)
- `WeaviateContracts.API.Cluster.Statistics.Interface` (protocol)
- `WeaviateContracts.API.Experimental` (struct)
- `WeaviateContracts.API.Experimental.ExportDbUsers` (struct)
- `WeaviateContracts.API.Experimental.ExportDbUsers.Interface` (protocol)
- `WeaviateContracts.API.Experimental.ImportDbUsers` (struct)
- `WeaviateContracts.API.Experimental.ImportDbUsers.Interface` (protocol)
- `WeaviateContracts.API.Experimental.ImportDbUsers.Request` (enum)
- `WeaviateContracts.API.Experimental.ImportDbUsers.Request.Create` (struct)
- `WeaviateContracts.API.Experimental.Interface` (protocol)
- `WeaviateContracts.API.Export` (struct)
- `WeaviateContracts.API.Export.Interface` (protocol)
- `WeaviateContracts.API.Export.Request` (enum)
- `WeaviateContracts.API.Export.Request.Create` (struct)
- `WeaviateContracts.API.Export.Request.Create.FileFormat` (enum)
- `WeaviateContracts.API.Graphql` (struct)
- `WeaviateContracts.API.Graphql.Batch` (struct)
- `WeaviateContracts.API.Graphql.Batch.Interface` (protocol)
- `WeaviateContracts.API.Graphql.Interface` (protocol)
- `WeaviateContracts.API.Graphql.Request` (enum)
- `WeaviateContracts.API.Graphql.Request.Create` (struct)
- `WeaviateContracts.API.Interface` (protocol)
- `WeaviateContracts.API.Mcp` (struct)
- `WeaviateContracts.API.Mcp.Interface` (protocol)
- `WeaviateContracts.API.Meta` (struct)
- `WeaviateContracts.API.Meta.Interface` (protocol)
- `WeaviateContracts.API.Namespaces` (struct)
- `WeaviateContracts.API.Namespaces.Interface` (protocol)
- `WeaviateContracts.API.Namespaces.Request` (enum)
- `WeaviateContracts.API.Namespaces.Request.Create` (struct)
- `WeaviateContracts.API.Namespaces.Request.Update` (struct)
- `WeaviateContracts.API.Nodes` (struct)
- `WeaviateContracts.API.Nodes.Interface` (protocol)
- `WeaviateContracts.API.Nodes.Request` (enum)
- `WeaviateContracts.API.Nodes.Request.GetClassNameQuery` (struct)
- `WeaviateContracts.API.Nodes.Request.GetQuery` (struct)
- `WeaviateContracts.API.Objects` (struct)
- `WeaviateContracts.API.Objects.Interface` (protocol)
- `WeaviateContracts.API.Objects.References` (struct)
- `WeaviateContracts.API.Objects.References.Interface` (protocol)
- `WeaviateContracts.API.Objects.References.Request` (enum)
- `WeaviateContracts.API.Objects.References.Request.AddClassName` (struct)
- `WeaviateContracts.API.Objects.References.Request.AddClassNameQuery` (struct)
- `WeaviateContracts.API.Objects.References.Request.AddId` (struct)
- `WeaviateContracts.API.Objects.References.Request.AddIdQuery` (struct)
- `WeaviateContracts.API.Objects.References.Request.DeleteClassName` (struct)
- `WeaviateContracts.API.Objects.References.Request.DeleteClassNameQuery` (struct)
- `WeaviateContracts.API.Objects.References.Request.DeleteId` (struct)
- `WeaviateContracts.API.Objects.References.Request.DeleteIdQuery` (struct)
- `WeaviateContracts.API.Objects.References.Request.ReplaceClassNameQuery` (struct)
- `WeaviateContracts.API.Objects.References.Request.ReplaceIdQuery` (struct)
- `WeaviateContracts.API.Objects.Request` (enum)
- `WeaviateContracts.API.Objects.Request.Create` (struct)
- `WeaviateContracts.API.Objects.Request.CreateQuery` (struct)
- `WeaviateContracts.API.Objects.Request.DeleteClassNameQuery` (struct)
- `WeaviateContracts.API.Objects.Request.DeleteIdQuery` (struct)
- `WeaviateContracts.API.Objects.Request.GetClassNameQuery` (struct)
- `WeaviateContracts.API.Objects.Request.GetIdQuery` (struct)
- `WeaviateContracts.API.Objects.Request.HeadClassNameQuery` (struct)
- `WeaviateContracts.API.Objects.Request.ListQuery` (struct)
- `WeaviateContracts.API.Objects.Request.ReplaceClassName` (struct)
- `WeaviateContracts.API.Objects.Request.ReplaceClassNameQuery` (struct)
- `WeaviateContracts.API.Objects.Request.ReplaceId` (struct)
- `WeaviateContracts.API.Objects.Request.ReplaceIdQuery` (struct)
- `WeaviateContracts.API.Objects.Request.UpdateClassName` (struct)
- `WeaviateContracts.API.Objects.Request.UpdateClassNameQuery` (struct)
- `WeaviateContracts.API.Objects.Request.UpdateId` (struct)
- `WeaviateContracts.API.Objects.Request.UpdateIdQuery` (struct)
- `WeaviateContracts.API.Objects.Validate` (struct)
- `WeaviateContracts.API.Objects.Validate.Interface` (protocol)
- `WeaviateContracts.API.Objects.Validate.Request` (enum)
- `WeaviateContracts.API.Objects.Validate.Request.Create` (struct)
- `WeaviateContracts.API.Replication` (struct)
- `WeaviateContracts.API.Replication.Interface` (protocol)
- `WeaviateContracts.API.Replication.Rebalance` (struct)
- `WeaviateContracts.API.Replication.Rebalance.Approve` (struct)
- `WeaviateContracts.API.Replication.Rebalance.Approve.Interface` (protocol)
- `WeaviateContracts.API.Replication.Rebalance.Interface` (protocol)
- `WeaviateContracts.API.Replication.Rebalance.Request` (enum)
- `WeaviateContracts.API.Replication.Rebalance.Request.Create` (struct)
- `WeaviateContracts.API.Replication.Rebalance.Request.GetHeaders` (struct)
- `WeaviateContracts.API.Replication.Rebalance.Request.GetHeaders.Values` (struct)
- `WeaviateContracts.API.Replication.Rebalance.Stop` (struct)
- `WeaviateContracts.API.Replication.Rebalance.Stop.Interface` (protocol)
- `WeaviateContracts.API.Replication.Replicate` (struct)
- `WeaviateContracts.API.Replication.Replicate.ForceDelete` (struct)
- `WeaviateContracts.API.Replication.Replicate.ForceDelete.Interface` (protocol)
- `WeaviateContracts.API.Replication.Replicate.ForceDelete.Request` (enum)
- `WeaviateContracts.API.Replication.Replicate.ForceDelete.Request.Create` (struct)
- `WeaviateContracts.API.Replication.Replicate.Interface` (protocol)
- `WeaviateContracts.API.Replication.Replicate.List` (struct)
- `WeaviateContracts.API.Replication.Replicate.List.Interface` (protocol)
- `WeaviateContracts.API.Replication.Replicate.List.Request` (enum)
- `WeaviateContracts.API.Replication.Replicate.List.Request.GetQuery` (struct)
- `WeaviateContracts.API.Replication.Replicate.Request` (enum)
- `WeaviateContracts.API.Replication.Replicate.Request.Create` (struct)
- `WeaviateContracts.API.Replication.Replicate.Request.Create.TypeValue` (enum)
- `WeaviateContracts.API.Replication.Replicate.Request.GetQuery` (struct)
- `WeaviateContracts.API.Replication.Scale` (struct)
- `WeaviateContracts.API.Replication.Scale.Interface` (protocol)
- `WeaviateContracts.API.Replication.Scale.Request` (enum)
- `WeaviateContracts.API.Replication.Scale.Request.Create` (struct)
- `WeaviateContracts.API.Replication.Scale.Request.Create.ShardScaleActions` (struct)
- `WeaviateContracts.API.Replication.Scale.Request.GetQuery` (struct)
- `WeaviateContracts.API.Replication.ShardingState` (struct)
- `WeaviateContracts.API.Replication.ShardingState.Interface` (protocol)
- `WeaviateContracts.API.Replication.ShardingState.Request` (enum)
- `WeaviateContracts.API.Replication.ShardingState.Request.GetQuery` (struct)
- `WeaviateContracts.API.Reply` (enum)
- `WeaviateContracts.API.Reply.Get` (struct)
- `WeaviateContracts.API.Schema` (struct)
- `WeaviateContracts.API.Schema.Indexes` (struct)
- `WeaviateContracts.API.Schema.Indexes.Interface` (protocol)
- `WeaviateContracts.API.Schema.Interface` (protocol)
- `WeaviateContracts.API.Schema.Properties` (struct)
- `WeaviateContracts.API.Schema.Properties.Index` (struct)
- `WeaviateContracts.API.Schema.Properties.Index.Interface` (protocol)
- `WeaviateContracts.API.Schema.Properties.Index.Request` (enum)
- `WeaviateContracts.API.Schema.Properties.Index.Request.RebuildQuery` (struct)
- `WeaviateContracts.API.Schema.Properties.Index.Request.Upsert` (struct)
- `WeaviateContracts.API.Schema.Properties.Index.Request.UpsertQuery` (struct)
- `WeaviateContracts.API.Schema.Properties.Interface` (protocol)
- `WeaviateContracts.API.Schema.Properties.Request` (enum)
- `WeaviateContracts.API.Schema.Properties.Request.Create` (struct)
- `WeaviateContracts.API.Schema.Properties.Request.Create.Tokenization` (enum)
- `WeaviateContracts.API.Schema.Properties.Request.Tokenize` (struct)
- `WeaviateContracts.API.Schema.Request` (enum)
- `WeaviateContracts.API.Schema.Request.Create` (struct)
- `WeaviateContracts.API.Schema.Request.GetClassNameHeaders` (struct)
- `WeaviateContracts.API.Schema.Request.GetClassNameHeaders.Values` (struct)
- `WeaviateContracts.API.Schema.Request.GetHeaders` (struct)
- `WeaviateContracts.API.Schema.Request.GetHeaders.Values` (struct)
- `WeaviateContracts.API.Schema.Request.Update` (struct)
- `WeaviateContracts.API.Schema.Shards` (struct)
- `WeaviateContracts.API.Schema.Shards.Interface` (protocol)
- `WeaviateContracts.API.Schema.Shards.Request` (enum)
- `WeaviateContracts.API.Schema.Shards.Request.ListQuery` (struct)
- `WeaviateContracts.API.Schema.Shards.Request.Update` (struct)
- `WeaviateContracts.API.Schema.Tenants` (struct)
- `WeaviateContracts.API.Schema.Tenants.Interface` (protocol)
- `WeaviateContracts.API.Schema.Tenants.Request` (enum)
- `WeaviateContracts.API.Schema.Tenants.Request.GetHeaders` (struct)
- `WeaviateContracts.API.Schema.Tenants.Request.GetHeaders.Values` (struct)
- `WeaviateContracts.API.Schema.Tenants.Request.HeadHeaders` (struct)
- `WeaviateContracts.API.Schema.Tenants.Request.HeadHeaders.Values` (struct)
- `WeaviateContracts.API.Schema.Tenants.Request.ListHeaders` (struct)
- `WeaviateContracts.API.Schema.Tenants.Request.ListHeaders.Values` (struct)
- `WeaviateContracts.API.Schema.Vectors` (struct)
- `WeaviateContracts.API.Schema.Vectors.Index` (struct)
- `WeaviateContracts.API.Schema.Vectors.Index.Interface` (protocol)
- `WeaviateContracts.API.Schema.Vectors.Interface` (protocol)
- `WeaviateContracts.API.Search` (struct)
- `WeaviateContracts.API.Search.Interface` (protocol)
- `WeaviateContracts.API.Search.Request` (enum)
- `WeaviateContracts.API.Search.Request.Bm25` (struct)
- `WeaviateContracts.API.Search.Request.Bm25.ConsistencyLevel` (enum)
- `WeaviateContracts.API.Search.Request.Bm25.ReturnMetadata` (enum)
- `WeaviateContracts.API.Search.Request.Hybrid` (struct)
- `WeaviateContracts.API.Search.Request.Hybrid.ConsistencyLevel` (enum)
- `WeaviateContracts.API.Search.Request.Hybrid.FusionType` (enum)
- `WeaviateContracts.API.Search.Request.Hybrid.ReturnMetadata` (enum)
- `WeaviateContracts.API.Search.Request.NearObject` (struct)
- `WeaviateContracts.API.Search.Request.NearObject.ConsistencyLevel` (enum)
- `WeaviateContracts.API.Search.Request.NearObject.ReturnMetadata` (enum)
- `WeaviateContracts.API.Search.Request.NearText` (struct)
- `WeaviateContracts.API.Search.Request.NearText.ConsistencyLevel` (enum)
- `WeaviateContracts.API.Search.Request.NearText.ReturnMetadata` (enum)
- `WeaviateContracts.API.Search.Request.NearVector` (struct)
- `WeaviateContracts.API.Search.Request.NearVector.ConsistencyLevel` (enum)
- `WeaviateContracts.API.Search.Request.NearVector.ReturnMetadata` (enum)
- `WeaviateContracts.API.Tasks` (struct)
- `WeaviateContracts.API.Tasks.Interface` (protocol)
- `WeaviateContracts.API.Tokenize` (struct)
- `WeaviateContracts.API.Tokenize.Interface` (protocol)
- `WeaviateContracts.API.Tokenize.Request` (enum)
- `WeaviateContracts.API.Tokenize.Request.Create` (struct)
- `WeaviateContracts.API.Tokenize.Request.Create.Tokenization` (enum)
- `WeaviateContracts.API.Users` (struct)
- `WeaviateContracts.API.Users.Db` (struct)
- `WeaviateContracts.API.Users.Db.Expiration` (struct)
- `WeaviateContracts.API.Users.Db.Expiration.Interface` (protocol)
- `WeaviateContracts.API.Users.Db.Expiration.Request` (enum)
- `WeaviateContracts.API.Users.Db.Expiration.Request.Set` (struct)
- `WeaviateContracts.API.Users.Db.Interface` (protocol)
- `WeaviateContracts.API.Users.Db.Request` (enum)
- `WeaviateContracts.API.Users.Db.Request.Create` (struct)
- `WeaviateContracts.API.Users.Db.Request.Deactivate` (struct)
- `WeaviateContracts.API.Users.Db.Request.GetQuery` (struct)
- `WeaviateContracts.API.Users.Db.Request.ListQuery` (struct)
- `WeaviateContracts.API.Users.Interface` (protocol)
- `WeaviateContracts.API.Users.OwnInfo` (struct)
- `WeaviateContracts.API.Users.OwnInfo.Interface` (protocol)
- `WeaviateContracts.API.WellKnown` (struct)
- `WeaviateContracts.API.WellKnown.Interface` (protocol)
- `WeaviateContracts.API.WellKnown.Live` (struct)
- `WeaviateContracts.API.WellKnown.Live.Interface` (protocol)
- `WeaviateContracts.API.WellKnown.OpenidConfiguration` (struct)
- `WeaviateContracts.API.WellKnown.OpenidConfiguration.Interface` (protocol)
- `WeaviateContracts.API.WellKnown.OpenidConfiguration.Reply` (enum)
- `WeaviateContracts.API.WellKnown.OpenidConfiguration.Reply.Get` (struct)
- `WeaviateContracts.API.WellKnown.Ready` (struct)
- `WeaviateContracts.API.WellKnown.Ready.Interface` (protocol)

### Weaviate_Test_Support

- `WeaviateContracts.API.Laws` (enum)

### Weaviate_Types

- `169` (generated declarations)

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
that file.
