public import Weaviate_Types

extension Weaviate.Path.Backups.Item {
    public struct Restore: Sendable {
        package let contract: WeaviateContracts.API
        package let backend: String
        package let id: String
    }
}

extension Weaviate.Path.Backups.Item {
    public var restore: Weaviate.Path.Backups.Item.Restore { .init(contract: contract, backend: backend, id: id) }
}

extension Weaviate.Path.Backups.Item.Restore {
    public func get(bucket: String? = nil, path: String? = nil) async throws(Weaviate.Failure) -> Weaviate.BackupRestoreStatusResponse {
        try await self.contract.backups.restore.get(backend: self.backend, id: self.id, WeaviateContracts.API.Backups.Restore.Request.GetQuery(bucket: bucket, path: path))
    }

    public func create(
        config: Weaviate.RestoreConfig? = nil,
        include: [String]? = nil,
        exclude: [String]? = nil,
        nodeMapping: [String: String]? = nil,
        overwriteAlias: Bool? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.BackupRestoreResponse {
        try await self.contract.backups.restore.create(
            backend: self.backend,
            id: self.id,
            WeaviateContracts.API.Backups.Restore.Request.Create(config: config, include: include, exclude: exclude, nodeMapping: nodeMapping, overwriteAlias: overwriteAlias)
        )
    }

    public func cancel(bucket: String? = nil, path: String? = nil) async throws(Weaviate.Failure) {
        try await self.contract.backups.restore.cancel(backend: self.backend, id: self.id, WeaviateContracts.API.Backups.Restore.Request.CancelQuery(bucket: bucket, path: path))
    }
}
