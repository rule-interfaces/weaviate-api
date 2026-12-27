public import Weaviate_Types

extension Weaviate.Path.Classifications {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let id: String
    }
}

extension Weaviate.Path.Classifications {
    public func callAsFunction(_ id: String) -> Weaviate.Path.Classifications.Item { .init(contract: contract, id: id) }
}

extension Weaviate.Path.Classifications.Item {
    public func get() async throws(Weaviate.Failure) -> Weaviate.Classification { try await self.contract.classifications.get(id: self.id) }
}
