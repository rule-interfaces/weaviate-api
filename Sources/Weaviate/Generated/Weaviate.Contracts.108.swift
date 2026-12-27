public import Weaviate_Types

extension Weaviate.Path {
    public struct Batch: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var batch: Weaviate.Path.Batch { .init(contract: contract) }
}
