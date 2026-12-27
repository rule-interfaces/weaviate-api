public import Weaviate_Types

extension Weaviate.Path.Backups {
    public struct ItemStep: Sendable {
        package let contract: WeaviateContracts.API
        package let backend: String
    }
}

extension Weaviate.Path.Backups {
    public func callAsFunction(_ backend: String) -> Weaviate.Path.Backups.ItemStep { .init(contract: contract, backend: backend) }
}

extension Weaviate.Path.Backups.ItemStep {
    public func list(order: WeaviateContracts.API.Backups.Request.ListQuery.Order? = nil) async throws(Weaviate.Failure) -> [WeaviateContracts.API.Backups.Reply.List] {
        try await self.contract.backups.list(backend: self.backend, WeaviateContracts.API.Backups.Request.ListQuery(order: order))
    }

    public func create(
        id: String? = nil,
        config: Weaviate.BackupConfig? = nil,
        include: [String]? = nil,
        exclude: [String]? = nil,
        includeUsers: [String]? = nil,
        includeRoles: [String]? = nil,
        incrementalBaseBackupId: String? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.BackupCreateResponse {
        try await self.contract.backups.create(
            backend: self.backend,
            WeaviateContracts.API.Backups.Request.Create(
                id: id,
                config: config,
                include: include,
                exclude: exclude,
                includeUsers: includeUsers,
                includeRoles: includeRoles,
                incrementalBaseBackupId: incrementalBaseBackupId
            )
        )
    }
}
