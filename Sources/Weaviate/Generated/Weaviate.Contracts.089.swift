public import Weaviate_Types

extension Weaviate.Path.Authz.Roles.Item {
    public struct UserAssignments: Sendable {
        package let contract: WeaviateContracts.API
        package let id: String
    }
}

extension Weaviate.Path.Authz.Roles.Item {
    public var userAssignments: Weaviate.Path.Authz.Roles.Item.UserAssignments { .init(contract: contract, id: id) }
}

extension Weaviate.Path.Authz.Roles.Item.UserAssignments {
    public func list() async throws(Weaviate.Failure) -> [WeaviateContracts.API.Authz.Roles.UserAssignments.Reply.List] { try await self.contract.authz.roles.userAssignments.list(id: self.id) }
}
