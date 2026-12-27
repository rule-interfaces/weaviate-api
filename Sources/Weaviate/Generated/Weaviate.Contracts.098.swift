public import Weaviate_Types

extension Weaviate.Path.Authz.Groups.Item {
    public struct GroupType: Sendable {
        package let contract: WeaviateContracts.API
        package let id: String
        package let groupType: String
    }
}

extension Weaviate.Path.Authz.Groups.Item {
    public func groupType(_ groupType: String) -> Weaviate.Path.Authz.Groups.Item.GroupType { .init(contract: contract, id: id, groupType: groupType) }
}

extension Weaviate.Path.Authz.Groups.Item.GroupType {
    public func list(includeFullRoles: Bool? = nil) async throws(Weaviate.Failure) -> [Weaviate.Role] {
        try await self.contract.authz.groups.roles.list(id: self.id, groupType: self.groupType, WeaviateContracts.API.Authz.Groups.Roles.Request.ListQuery(includeFullRoles: includeFullRoles))
    }
}
