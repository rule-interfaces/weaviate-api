public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Users.Db {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Expiration: Expiration.Interface, Sendable {
        public protocol Interface {
            func set(userId: String, _ request: WeaviateContracts.API.Users.Db.Expiration.Request.Set) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Users.Db.Expiration: HTTP.Interface {}

extension WeaviateContracts.API.Users.Db.Expiration.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users/db"
        \.userId
        "expiration"
        HTTP.Body.json(WeaviateContracts.API.Users.Db.Expiration.Request.Set.self)
    }
}

extension WeaviateContracts.API.Users.Db.Expiration {
    public enum Request {}
}

extension WeaviateContracts.API.Users.Db.Expiration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("neverExpires")
        public var neverExpires: Bool?

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, neverExpires: Bool? = nil) {
            self.expiresAt = expiresAt
            self.neverExpires = neverExpires
        }
    }
}
