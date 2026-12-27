public import Coder
public import IETF_RFC_3339
public import Weaviate_Types

extension Weaviate.Path.Users.User {
    public struct Expiration: Sendable {
        package let contract: WeaviateContracts.API
        package let userId: String
    }
}

extension Weaviate.Path.Users.User {
    public var expiration: Weaviate.Path.Users.User.Expiration { .init(contract: contract, userId: userId) }
}

extension Weaviate.Path.Users.User.Expiration {
    public func set(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, neverExpires: Bool? = nil) async throws(Weaviate.Failure) {
        try await self.contract.users.db.expiration.set(userId: self.userId, WeaviateContracts.API.Users.Db.Expiration.Request.Set(expiresAt: expiresAt, neverExpires: neverExpires))
    }
}
