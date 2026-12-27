public import Weaviate_Types

extension Weaviate.Path {
    public struct Aggregate: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var aggregate: Weaviate.Path.Aggregate { .init(contract: contract) }
}
