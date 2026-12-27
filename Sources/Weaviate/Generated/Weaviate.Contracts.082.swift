public import Weaviate_Types

extension Weaviate.Path {
    public struct Experimental: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var experimental: Weaviate.Path.Experimental { .init(contract: contract) }
}
