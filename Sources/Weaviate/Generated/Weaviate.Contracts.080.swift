public import Coder
public import IETF_RFC_3339
public import Weaviate_Types

extension Weaviate.Path.Users {
    public struct User: Sendable {
        package let contract: WeaviateContracts.API
        package let userId: String
    }
}

extension Weaviate.Path.Users {
    public func user(_ userId: String) -> Weaviate.Path.Users.User { .init(contract: contract, userId: userId) }
}

extension Weaviate.Path.Users.User {
    public func get(includeLastUsedTime: Bool? = nil) async throws(Weaviate.Failure) -> Weaviate.DBUserInfo {
        try await self.contract.users.db.get(userId: self.userId, WeaviateContracts.API.Users.Db.Request.GetQuery(includeLastUsedTime: includeLastUsedTime))
    }

    public func create(
        import: Bool? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.UserApiKey {
        try await self.contract.users.db.create(userId: self.userId, WeaviateContracts.API.Users.Db.Request.Create(import: `import`, createTime: createTime, expiresAt: expiresAt))
    }

    public func delete() async throws(Weaviate.Failure) { try await self.contract.users.db.delete(userId: self.userId) }

    public func rotateKey() async throws(Weaviate.Failure) -> Weaviate.UserApiKey { try await self.contract.users.db.rotateKey(userId: self.userId) }

    public func activate() async throws(Weaviate.Failure) { try await self.contract.users.db.activate(userId: self.userId) }

    public func deactivate(revokeKey: Bool? = nil) async throws(Weaviate.Failure) {
        try await self.contract.users.db.deactivate(userId: self.userId, WeaviateContracts.API.Users.Db.Request.Deactivate(revokeKey: revokeKey))
    }
}
