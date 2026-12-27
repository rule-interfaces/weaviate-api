public import Weaviate_Types

extension Weaviate.Path {
    public struct Search: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var search: Weaviate.Path.Search { .init(contract: contract) }
}
