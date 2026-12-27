public import Weaviate_Types

extension Weaviate.Path.Authz {
    public struct GroupsOfType: Sendable {
        package let contract: WeaviateContracts.API
        package let groupType: String
    }
}

extension Weaviate.Path.Authz {
    public func groupsOfType(_ groupType: String) -> Weaviate.Path.Authz.GroupsOfType { .init(contract: contract, groupType: groupType) }
}

extension Weaviate.Path.Authz.GroupsOfType {
    public func list() async throws(Weaviate.Failure) -> [String] { try await self.contract.authz.groups.list(groupType: self.groupType) }
}
