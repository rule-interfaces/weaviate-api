public import Weaviate_Types

extension Weaviate.Path {
    public struct Authz: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var authz: Weaviate.Path.Authz { .init(contract: contract) }
}
