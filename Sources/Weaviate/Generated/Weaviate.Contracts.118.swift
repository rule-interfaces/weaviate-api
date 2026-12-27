public import Weaviate_Types

extension Weaviate.Path.Schema.Item {
    public struct Indexes: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
    }
}

extension Weaviate.Path.Schema.Item {
    public var indexes: Weaviate.Path.Schema.Item.Indexes { .init(contract: contract, className: className) }
}

extension Weaviate.Path.Schema.Item.Indexes {
    public func get() async throws(Weaviate.Failure) -> Weaviate.IndexStatusResponse { try await self.contract.schema.indexes.get(className: self.className) }
}
