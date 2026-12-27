public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Db: Db.Interface, Sendable {
        public protocol Interface {
            var expiration: WeaviateContracts.API.Users.Db.Expiration { get }
            func list(_ query: WeaviateContracts.API.Users.Db.Request.ListQuery) async throws(Weaviate.Failure) -> [Weaviate.DBUserInfo]
            func get(userId: String, _ query: WeaviateContracts.API.Users.Db.Request.GetQuery) async throws(Weaviate.Failure) -> Weaviate.DBUserInfo
            func create(userId: String, _ request: WeaviateContracts.API.Users.Db.Request.Create) async throws(Weaviate.Failure) -> Weaviate.UserApiKey
            func delete(userId: String) async throws(Weaviate.Failure)
            func rotateKey(userId: String) async throws(Weaviate.Failure) -> Weaviate.UserApiKey
            func activate(userId: String) async throws(Weaviate.Failure)
            func deactivate(userId: String, _ request: WeaviateContracts.API.Users.Db.Request.Deactivate) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Users.Db: HTTP.Interface {}

extension WeaviateContracts.API.Users.Db.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users/db"
        HTTP.Query.form(WeaviateContracts.API.Users.Db.Request.ListQuery.self)
    }
}

extension WeaviateContracts.API.Users.Db.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users/db"
        \.userId
        HTTP.Query.form(WeaviateContracts.API.Users.Db.Request.GetQuery.self)
    }
}

extension WeaviateContracts.API.Users.Db.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users/db"
        \.userId
        HTTP.Body.json(WeaviateContracts.API.Users.Db.Request.Create.self)
    }
}

extension WeaviateContracts.API.Users.Db.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users/db"
        \.userId
    }
}

extension WeaviateContracts.API.Users.Db.RotateKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users/db"
        \.userId
        "rotate-key"
    }
}

extension WeaviateContracts.API.Users.Db.Activate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users/db"
        \.userId
        "activate"
    }
}

extension WeaviateContracts.API.Users.Db.Deactivate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users/db"
        \.userId
        "deactivate"
        HTTP.Body.json(WeaviateContracts.API.Users.Db.Request.Deactivate.self)
    }
}

extension WeaviateContracts.API.Users.Db {
    public enum Request {}
}

extension WeaviateContracts.API.Users.Db.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("includeLastUsedTime")
        public var includeLastUsedTime: Bool?

        public init(includeLastUsedTime: Bool? = nil) {
            self.includeLastUsedTime = includeLastUsedTime
        }
    }
}

extension WeaviateContracts.API.Users.Db.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("includeLastUsedTime")
        public var includeLastUsedTime: Bool?

        public init(includeLastUsedTime: Bool? = nil) {
            self.includeLastUsedTime = includeLastUsedTime
        }
    }
}

extension WeaviateContracts.API.Users.Db.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var `import`: Bool?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(import: Bool? = nil, createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.`import` = `import`
            self.createTime = createTime
            self.expiresAt = expiresAt
        }
    }
}

extension WeaviateContracts.API.Users.Db.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deactivate: Hashable, Sendable, JSON.Coded {
        public var revokeKey: Bool?

        public init(revokeKey: Bool? = nil) {
            self.revokeKey = revokeKey
        }
    }
}
