public import Weaviate_Types

extension Weaviate.Path.Experimental {
    public struct ImportDbUsers: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Experimental {
    public var importDbUsers: Weaviate.Path.Experimental.ImportDbUsers { .init(contract: contract) }
}

extension Weaviate.Path.Experimental.ImportDbUsers {
    public func create(users: [Weaviate.DBUserCredential], namespace: String? = nil) async throws(Weaviate.Failure) -> Weaviate.UserImportResponse {
        try await self.contract.experimental.importDbUsers.create(WeaviateContracts.API.Experimental.ImportDbUsers.Request.Create(users: users, namespace: namespace))
    }
}
