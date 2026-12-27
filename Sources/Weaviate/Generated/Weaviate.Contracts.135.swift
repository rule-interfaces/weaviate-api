public import Weaviate_Types

extension Weaviate.Path {
    public struct Export: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var export: Weaviate.Path.Export { .init(contract: contract) }
}
