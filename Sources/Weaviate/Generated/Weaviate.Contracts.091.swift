public import Weaviate_Types

extension Weaviate.Path.Authz {
    public struct Users: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Authz {
    public var users: Weaviate.Path.Authz.Users { .init(contract: contract) }
}
