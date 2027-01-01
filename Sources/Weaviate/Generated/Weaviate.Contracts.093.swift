public import Weaviate_Types

extension Weaviate.Path.Authz.Users.Item {
    public struct Roles: Sendable {
        package let contract: WeaviateContracts.API
        package let id: String
    }
}

extension Weaviate.Path.Authz.Users.Item {
    public var roles: Weaviate.Path.Authz.Users.Item.Roles { .init(contract: contract, id: id) }
}

extension Weaviate.Path.Authz.Users.Item.Roles {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Weaviate.Failure) -> [Weaviate.Role] { try await self.contract.authz.users.roles.list(id: self.id) }
}
