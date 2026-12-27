public import Weaviate_Types

extension Weaviate.Path {
    public struct Users: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var users: Weaviate.Path.Users { .init(contract: contract) }
}
