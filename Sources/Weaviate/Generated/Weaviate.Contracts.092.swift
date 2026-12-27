public import Weaviate_Types

extension Weaviate.Path.Authz.Users {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let id: String
    }
}

extension Weaviate.Path.Authz.Users {
    public func callAsFunction(_ id: String) -> Weaviate.Path.Authz.Users.Item { .init(contract: contract, id: id) }
}

extension Weaviate.Path.Authz.Users.Item {
    public func assign(roles: [String]? = nil, userType: WeaviateContracts.API.Authz.Users.Request.Assign.UserType? = nil) async throws(Weaviate.Failure) {
        try await self.contract.authz.users.assign(id: self.id, WeaviateContracts.API.Authz.Users.Request.Assign(roles: roles, userType: userType))
    }

    public func revoke(roles: [String]? = nil, userType: WeaviateContracts.API.Authz.Users.Request.Revoke.UserType? = nil) async throws(Weaviate.Failure) {
        try await self.contract.authz.users.revoke(id: self.id, WeaviateContracts.API.Authz.Users.Request.Revoke(roles: roles, userType: userType))
    }
}
