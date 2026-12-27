public import Weaviate_Types

extension Weaviate.Path.Authz.Groups.Item {
    public struct Roles: Sendable {
        package let contract: WeaviateContracts.API
        package let id: String
    }
}

extension Weaviate.Path.Authz.Groups.Item {
    public var roles: Weaviate.Path.Authz.Groups.Item.Roles { .init(contract: contract, id: id) }
}
