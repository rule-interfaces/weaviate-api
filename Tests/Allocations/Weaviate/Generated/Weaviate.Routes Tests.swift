#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import Testing
    import Weaviate

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("WeaviateContracts.API.WellKnown.Live.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.WellKnown.Live.Get.route) }
            Self.record("WeaviateContracts.API.WellKnown.Ready.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.WellKnown.Ready.Get.route) }
            Self.record("WeaviateContracts.API.WellKnown.OpenidConfiguration.Get.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.WellKnown.OpenidConfiguration.Get.route) }
            Self.record("WeaviateContracts.API.Replication.Replicate.ForceDelete.Create.route", expected: 2) {
                Benchmark.consume(WeaviateContracts.API.Replication.Replicate.ForceDelete.Create.route)
            }
            Self.record("WeaviateContracts.API.Replication.Replicate.List.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Replication.Replicate.List.Get.route) }
            Self.record("WeaviateContracts.API.Replication.Replicate.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Replication.Replicate.Create.route) }
            Self.record("WeaviateContracts.API.Replication.Replicate.Delete.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Replication.Replicate.Delete.route) }
            Self.record("WeaviateContracts.API.Replication.Replicate.Get.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Replication.Replicate.Get.route) }
            Self.record("WeaviateContracts.API.Replication.Replicate.DeleteId.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Replication.Replicate.DeleteId.route) }
            Self.record("WeaviateContracts.API.Replication.Replicate.Cancel.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Replication.Replicate.Cancel.route) }
            Self.record("WeaviateContracts.API.Replication.ShardingState.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Replication.ShardingState.Get.route) }
            Self.record("WeaviateContracts.API.Replication.Scale.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Replication.Scale.Get.route) }
            Self.record("WeaviateContracts.API.Replication.Scale.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Replication.Scale.Create.route) }
            Self.record("WeaviateContracts.API.Replication.Rebalance.Stop.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Replication.Rebalance.Stop.Create.route) }
            Self.record("WeaviateContracts.API.Replication.Rebalance.Approve.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Replication.Rebalance.Approve.Create.route) }
            Self.record("WeaviateContracts.API.Replication.Rebalance.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Replication.Rebalance.Get.route) }
            Self.record("WeaviateContracts.API.Replication.Rebalance.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Replication.Rebalance.Create.route) }
            Self.record("WeaviateContracts.API.Replication.Rebalance.Delete.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Replication.Rebalance.Delete.route) }
            Self.record("WeaviateContracts.API.Users.OwnInfo.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Users.OwnInfo.Get.route) }
            Self.record("WeaviateContracts.API.Users.Db.Expiration.Set.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Users.Db.Expiration.Set.route) }
            Self.record("WeaviateContracts.API.Users.Db.List.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Users.Db.List.route) }
            Self.record("WeaviateContracts.API.Users.Db.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Users.Db.Get.route) }
            Self.record("WeaviateContracts.API.Users.Db.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Users.Db.Create.route) }
            Self.record("WeaviateContracts.API.Users.Db.Delete.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Users.Db.Delete.route) }
            Self.record("WeaviateContracts.API.Users.Db.RotateKey.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Users.Db.RotateKey.route) }
            Self.record("WeaviateContracts.API.Users.Db.Activate.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Users.Db.Activate.route) }
            Self.record("WeaviateContracts.API.Users.Db.Deactivate.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Users.Db.Deactivate.route) }
            Self.record("WeaviateContracts.API.Experimental.ExportDbUsers.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Experimental.ExportDbUsers.Create.route) }
            Self.record("WeaviateContracts.API.Experimental.ImportDbUsers.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Experimental.ImportDbUsers.Create.route) }
            Self.record("WeaviateContracts.API.Authz.Roles.Users.List.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Roles.Users.List.route) }
            Self.record("WeaviateContracts.API.Authz.Roles.UserAssignments.List.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Roles.UserAssignments.List.route) }
            Self.record("WeaviateContracts.API.Authz.Roles.GroupAssignments.List.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Roles.GroupAssignments.List.route) }
            Self.record("WeaviateContracts.API.Authz.Roles.List.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Authz.Roles.List.route) }
            Self.record("WeaviateContracts.API.Authz.Roles.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Authz.Roles.Create.route) }
            Self.record("WeaviateContracts.API.Authz.Roles.AddPermissions.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Roles.AddPermissions.route) }
            Self.record("WeaviateContracts.API.Authz.Roles.RemovePermissions.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Roles.RemovePermissions.route) }
            Self.record("WeaviateContracts.API.Authz.Roles.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Authz.Roles.Get.route) }
            Self.record("WeaviateContracts.API.Authz.Roles.Delete.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Authz.Roles.Delete.route) }
            Self.record("WeaviateContracts.API.Authz.Roles.HasPermission.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Roles.HasPermission.route) }
            Self.record("WeaviateContracts.API.Authz.Users.Roles.ListId.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Users.Roles.ListId.route) }
            Self.record("WeaviateContracts.API.Authz.Users.Roles.ListIdUserType.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Users.Roles.ListIdUserType.route) }
            Self.record("WeaviateContracts.API.Authz.Users.Assign.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Users.Assign.route) }
            Self.record("WeaviateContracts.API.Authz.Users.Revoke.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Users.Revoke.route) }
            Self.record("WeaviateContracts.API.Authz.Groups.Roles.List.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Groups.Roles.List.route) }
            Self.record("WeaviateContracts.API.Authz.Groups.Assign.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Groups.Assign.route) }
            Self.record("WeaviateContracts.API.Authz.Groups.Revoke.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Authz.Groups.Revoke.route) }
            Self.record("WeaviateContracts.API.Authz.Groups.List.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Authz.Groups.List.route) }
            Self.record("WeaviateContracts.API.Objects.References.AddId.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Objects.References.AddId.route) }
            Self.record("WeaviateContracts.API.Objects.References.ReplaceId.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Objects.References.ReplaceId.route) }
            Self.record("WeaviateContracts.API.Objects.References.DeleteId.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Objects.References.DeleteId.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("WeaviateContracts.API.Objects.References.AddClassName.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Objects.References.AddClassName.route) }
            Self.record("WeaviateContracts.API.Objects.References.ReplaceClassName.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Objects.References.ReplaceClassName.route) }
            Self.record("WeaviateContracts.API.Objects.References.DeleteClassName.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Objects.References.DeleteClassName.route) }
            Self.record("WeaviateContracts.API.Objects.Validate.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.Validate.Create.route) }
            Self.record("WeaviateContracts.API.Objects.List.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.List.route) }
            Self.record("WeaviateContracts.API.Objects.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.Create.route) }
            Self.record("WeaviateContracts.API.Objects.GetId.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.GetId.route) }
            Self.record("WeaviateContracts.API.Objects.ReplaceId.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.ReplaceId.route) }
            Self.record("WeaviateContracts.API.Objects.UpdateId.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.UpdateId.route) }
            Self.record("WeaviateContracts.API.Objects.DeleteId.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.DeleteId.route) }
            Self.record("WeaviateContracts.API.Objects.HeadId.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.HeadId.route) }
            Self.record("WeaviateContracts.API.Objects.GetClassName.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.GetClassName.route) }
            Self.record("WeaviateContracts.API.Objects.ReplaceClassName.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.ReplaceClassName.route) }
            Self.record("WeaviateContracts.API.Objects.UpdateClassName.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.UpdateClassName.route) }
            Self.record("WeaviateContracts.API.Objects.DeleteClassName.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.DeleteClassName.route) }
            Self.record("WeaviateContracts.API.Objects.HeadClassName.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Objects.HeadClassName.route) }
            Self.record("WeaviateContracts.API.Batch.Objects.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Batch.Objects.Create.route) }
            Self.record("WeaviateContracts.API.Batch.Objects.Delete.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Batch.Objects.Delete.route) }
            Self.record("WeaviateContracts.API.Batch.References.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Batch.References.Create.route) }
            Self.record("WeaviateContracts.API.Graphql.Batch.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Graphql.Batch.Create.route) }
            Self.record("WeaviateContracts.API.Graphql.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Graphql.Create.route) }
            Self.record("WeaviateContracts.API.Meta.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Meta.Get.route) }
            Self.record("WeaviateContracts.API.Tokenize.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Tokenize.Create.route) }
            Self.record("WeaviateContracts.API.Schema.Properties.Index.Upsert.route", expected: 4) { Benchmark.consume(WeaviateContracts.API.Schema.Properties.Index.Upsert.route) }
            Self.record("WeaviateContracts.API.Schema.Properties.Index.Delete.route", expected: 4) { Benchmark.consume(WeaviateContracts.API.Schema.Properties.Index.Delete.route) }
            Self.record("WeaviateContracts.API.Schema.Properties.Index.Rebuild.route", expected: 5) { Benchmark.consume(WeaviateContracts.API.Schema.Properties.Index.Rebuild.route) }
            Self.record("WeaviateContracts.API.Schema.Properties.Index.Cancel.route", expected: 5) { Benchmark.consume(WeaviateContracts.API.Schema.Properties.Index.Cancel.route) }
            Self.record("WeaviateContracts.API.Schema.Properties.Create.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Schema.Properties.Create.route) }
            Self.record("WeaviateContracts.API.Schema.Properties.Tokenize.route", expected: 4) { Benchmark.consume(WeaviateContracts.API.Schema.Properties.Tokenize.route) }
            Self.record("WeaviateContracts.API.Schema.Indexes.Get.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Schema.Indexes.Get.route) }
            Self.record("WeaviateContracts.API.Schema.Vectors.Index.Delete.route", expected: 4) { Benchmark.consume(WeaviateContracts.API.Schema.Vectors.Index.Delete.route) }
            Self.record("WeaviateContracts.API.Schema.Shards.List.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Schema.Shards.List.route) }
            Self.record("WeaviateContracts.API.Schema.Shards.Update.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Schema.Shards.Update.route) }
            Self.record("WeaviateContracts.API.Schema.Tenants.List.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Schema.Tenants.List.route) }
            Self.record("WeaviateContracts.API.Schema.Tenants.Create.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Schema.Tenants.Create.route) }
            Self.record("WeaviateContracts.API.Schema.Tenants.Update.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Schema.Tenants.Update.route) }
            Self.record("WeaviateContracts.API.Schema.Tenants.Delete.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Schema.Tenants.Delete.route) }
            Self.record("WeaviateContracts.API.Schema.Tenants.Get.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Schema.Tenants.Get.route) }
            Self.record("WeaviateContracts.API.Schema.Tenants.Head.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Schema.Tenants.Head.route) }
            Self.record("WeaviateContracts.API.Schema.GetHeaders.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Schema.GetHeaders.route) }
            Self.record("WeaviateContracts.API.Schema.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Schema.Create.route) }
            Self.record("WeaviateContracts.API.Schema.GetClassName.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Schema.GetClassName.route) }
            Self.record("WeaviateContracts.API.Schema.Update.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Schema.Update.route) }
            Self.record("WeaviateContracts.API.Schema.Delete.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Schema.Delete.route) }
            Self.record("WeaviateContracts.API.Aliases.List.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Aliases.List.route) }
            Self.record("WeaviateContracts.API.Aliases.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Aliases.Create.route) }
            Self.record("WeaviateContracts.API.Aliases.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Aliases.Get.route) }
            Self.record("WeaviateContracts.API.Aliases.Replace.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Aliases.Replace.route) }
            Self.record("WeaviateContracts.API.Aliases.Delete.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Aliases.Delete.route) }
            Self.record("WeaviateContracts.API.Namespaces.List.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Namespaces.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("WeaviateContracts.API.Namespaces.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Namespaces.Get.route) }
            Self.record("WeaviateContracts.API.Namespaces.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Namespaces.Create.route) }
            Self.record("WeaviateContracts.API.Namespaces.Update.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Namespaces.Update.route) }
            Self.record("WeaviateContracts.API.Namespaces.Delete.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Namespaces.Delete.route) }
            Self.record("WeaviateContracts.API.Namespaces.Suspend.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Namespaces.Suspend.route) }
            Self.record("WeaviateContracts.API.Namespaces.Resume.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Namespaces.Resume.route) }
            Self.record("WeaviateContracts.API.Backups.Restore.Get.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Backups.Restore.Get.route) }
            Self.record("WeaviateContracts.API.Backups.Restore.Create.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Backups.Restore.Create.route) }
            Self.record("WeaviateContracts.API.Backups.Restore.Cancel.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Backups.Restore.Cancel.route) }
            Self.record("WeaviateContracts.API.Backups.List.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Backups.List.route) }
            Self.record("WeaviateContracts.API.Backups.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Backups.Create.route) }
            Self.record("WeaviateContracts.API.Backups.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Backups.Get.route) }
            Self.record("WeaviateContracts.API.Backups.Cancel.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Backups.Cancel.route) }
            Self.record("WeaviateContracts.API.Export.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Export.Create.route) }
            Self.record("WeaviateContracts.API.Export.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Export.Get.route) }
            Self.record("WeaviateContracts.API.Export.Cancel.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Export.Cancel.route) }
            Self.record("WeaviateContracts.API.Cluster.Statistics.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Cluster.Statistics.Get.route) }
            Self.record("WeaviateContracts.API.Nodes.GetQuery.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Nodes.GetQuery.route) }
            Self.record("WeaviateContracts.API.Nodes.GetClassName.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Nodes.GetClassName.route) }
            Self.record("WeaviateContracts.API.Tasks.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Tasks.Get.route) }
            Self.record("WeaviateContracts.API.Classifications.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Classifications.Create.route) }
            Self.record("WeaviateContracts.API.Classifications.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Classifications.Get.route) }
            Self.record("WeaviateContracts.API.Mcp.Create.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Mcp.Create.route) }
            Self.record("WeaviateContracts.API.Mcp.Delete.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Mcp.Delete.route) }
            Self.record("WeaviateContracts.API.Aggregate.Run.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Aggregate.Run.route) }
            Self.record("WeaviateContracts.API.Search.Bm25.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Search.Bm25.route) }
            Self.record("WeaviateContracts.API.Search.Hybrid.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Search.Hybrid.route) }
            Self.record("WeaviateContracts.API.Search.NearObject.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Search.NearObject.route) }
            Self.record("WeaviateContracts.API.Search.NearText.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Search.NearText.route) }
            Self.record("WeaviateContracts.API.Search.NearVector.route", expected: 3) { Benchmark.consume(WeaviateContracts.API.Search.NearVector.route) }
            Self.record("WeaviateContracts.API.Get.route", expected: 2) { Benchmark.consume(WeaviateContracts.API.Get.route) }
            Self.record("Weaviate.Joined.Fields.shape", expected: 2) { Benchmark.consume(Weaviate.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Weaviate.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Weaviate.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Weaviate.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Weaviate.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Weaviate.Joined<Swift.Int64> = [1, 2]
                Self.record("Weaviate.Joined.Fields.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try Weaviate.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {} }
            }
        }
    }
#endif
