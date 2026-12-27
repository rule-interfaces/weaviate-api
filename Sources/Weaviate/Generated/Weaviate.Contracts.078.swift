public import Weaviate_Types

extension Weaviate.Path.Users {
    public struct OwnInfo: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Users {
    public var ownInfo: Weaviate.Path.Users.OwnInfo { .init(contract: contract) }
}

extension Weaviate.Path.Users.OwnInfo {
    public func get() async throws(Weaviate.Failure) -> Weaviate.UserOwnInfo { try await self.contract.users.ownInfo.get() }
}
