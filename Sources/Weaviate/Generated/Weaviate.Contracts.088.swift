public import Weaviate_Types

extension Weaviate.Path.Authz.Roles.Item {
    public struct Users: Sendable {
        package let contract: WeaviateContracts.API
        package let id: String
    }
}

extension Weaviate.Path.Authz.Roles.Item {
    public var users: Weaviate.Path.Authz.Roles.Item.Users { .init(contract: contract, id: id) }
}

extension Weaviate.Path.Authz.Roles.Item.Users {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Weaviate.Failure) -> [String] { try await self.contract.authz.roles.users.list(id: self.id) }
}
