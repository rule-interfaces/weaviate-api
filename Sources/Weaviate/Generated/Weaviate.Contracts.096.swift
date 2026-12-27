public import Weaviate_Types

extension Weaviate.Path.Authz.Groups {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let id: String
    }
}

extension Weaviate.Path.Authz.Groups {
    public func callAsFunction(_ id: String) -> Weaviate.Path.Authz.Groups.Item { .init(contract: contract, id: id) }
}

extension Weaviate.Path.Authz.Groups.Item {
    public func assign(roles: [String]? = nil, groupType: String? = nil) async throws(Weaviate.Failure) {
        try await self.contract.authz.groups.assign(id: self.id, WeaviateContracts.API.Authz.Groups.Request.Assign(roles: roles, groupType: groupType))
    }

    public func revoke(roles: [String]? = nil, groupType: String? = nil) async throws(Weaviate.Failure) {
        try await self.contract.authz.groups.revoke(id: self.id, WeaviateContracts.API.Authz.Groups.Request.Revoke(roles: roles, groupType: groupType))
    }
}
