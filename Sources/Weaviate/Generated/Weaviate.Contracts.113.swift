public import Weaviate_Types

extension Weaviate.Path {
    public struct Meta: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var meta: Weaviate.Path.Meta { .init(contract: contract) }
}

extension Weaviate.Path.Meta {
    public func get() async throws(Weaviate.Failure) -> Weaviate.Meta { try await self.contract.meta.get() }
}
