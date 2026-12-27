public import Weaviate_Types

extension Weaviate.Path.Authz {
    public struct Groups: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Authz {
    public var groups: Weaviate.Path.Authz.Groups { .init(contract: contract) }
}
