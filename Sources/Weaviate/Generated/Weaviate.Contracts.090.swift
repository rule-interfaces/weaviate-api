public import Weaviate_Types

extension Weaviate.Path.Authz.Roles.Item {
    public struct GroupAssignments: Sendable {
        package let contract: WeaviateContracts.API
        package let id: String
    }
}

extension Weaviate.Path.Authz.Roles.Item {
    public var groupAssignments: Weaviate.Path.Authz.Roles.Item.GroupAssignments { .init(contract: contract, id: id) }
}

extension Weaviate.Path.Authz.Roles.Item.GroupAssignments {
    public func list() async throws(Weaviate.Failure) -> [WeaviateContracts.API.Authz.Roles.GroupAssignments.Reply.List] { try await self.contract.authz.roles.groupAssignments.list(id: self.id) }
}
