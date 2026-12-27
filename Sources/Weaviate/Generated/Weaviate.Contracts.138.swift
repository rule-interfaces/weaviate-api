public import Weaviate_Types

extension Weaviate.Path {
    public struct Cluster: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var cluster: Weaviate.Path.Cluster { .init(contract: contract) }
}
