public import Weaviate_Types

extension Weaviate.Path {
    public struct Backups: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var backups: Weaviate.Path.Backups { .init(contract: contract) }
}
