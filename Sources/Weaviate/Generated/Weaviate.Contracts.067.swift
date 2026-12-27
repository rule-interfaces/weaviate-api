public import Weaviate_Types

extension Weaviate.Path {
    public struct Replication: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var replication: Weaviate.Path.Replication { .init(contract: contract) }
}
