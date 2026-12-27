public import Weaviate_Types

extension Weaviate.Path.Experimental {
    public struct ExportDbUsers: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Experimental {
    public var exportDbUsers: Weaviate.Path.Experimental.ExportDbUsers { .init(contract: contract) }
}

extension Weaviate.Path.Experimental.ExportDbUsers {
    public func create() async throws(Weaviate.Failure) -> Weaviate.UserExportResponse { try await self.contract.experimental.exportDbUsers.create() }
}
