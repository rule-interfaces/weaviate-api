public import Weaviate_Types

extension Weaviate.Path.Users {
    public struct Db: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Users {
    public var db: Weaviate.Path.Users.Db { .init(contract: contract) }
}

extension Weaviate.Path.Users.Db {
    public func list(includeLastUsedTime: Bool? = nil) async throws(Weaviate.Failure) -> [Weaviate.DBUserInfo] {
        try await self.contract.users.db.list(WeaviateContracts.API.Users.Db.Request.ListQuery(includeLastUsedTime: includeLastUsedTime))
    }
}
