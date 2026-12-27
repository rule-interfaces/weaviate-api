public import Weaviate_Types

extension Weaviate.Path.Authz.Users.Item {
    public struct UserType: Sendable {
        package let contract: WeaviateContracts.API
        package let id: String
        package let userType: String
    }
}

extension Weaviate.Path.Authz.Users.Item {
    public func userType(_ userType: String) -> Weaviate.Path.Authz.Users.Item.UserType { .init(contract: contract, id: id, userType: userType) }
}

extension Weaviate.Path.Authz.Users.Item.UserType {
    public func list(includeFullRoles: Bool? = nil) async throws(Weaviate.Failure) -> [Weaviate.Role] {
        try await self.contract.authz.users.roles.list(id: self.id, userType: self.userType, WeaviateContracts.API.Authz.Users.Roles.Request.ListIdUserTypeQuery(includeFullRoles: includeFullRoles))
    }
}
