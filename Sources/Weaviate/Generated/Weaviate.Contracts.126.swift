public import Weaviate_Types

extension Weaviate.Path.Schema.Item.VectorIndex {
    public struct Index: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
        package let vectorIndexName: String
    }
}

extension Weaviate.Path.Schema.Item.VectorIndex {
    public var index: Weaviate.Path.Schema.Item.VectorIndex.Index { .init(contract: contract, className: className, vectorIndexName: vectorIndexName) }
}

extension Weaviate.Path.Schema.Item.VectorIndex.Index {
    public func delete() async throws(Weaviate.Failure) { try await self.contract.schema.vectors.index.delete(className: self.className, vectorIndexName: self.vectorIndexName) }
}
