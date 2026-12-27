public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Schema {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shards: Shards.Interface, Sendable {
        public protocol Interface {
            func list(className: String, _ query: WeaviateContracts.API.Schema.Shards.Request.ListQuery) async throws(Weaviate.Failure) -> [Weaviate.ShardStatusGetResponse]
            func update(className: String, shardName: String, _ request: WeaviateContracts.API.Schema.Shards.Request.Update) async throws(Weaviate.Failure) -> Weaviate.ShardStatus
        }
    }
}

extension WeaviateContracts.API.Schema.Shards: HTTP.Interface {}

extension WeaviateContracts.API.Schema.Shards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/schema"
        \.className
        "shards"
        HTTP.Query.form(WeaviateContracts.API.Schema.Shards.Request.ListQuery.self)
    }
}

extension WeaviateContracts.API.Schema.Shards.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/schema"
        \.className
        "shards"
        \.shardName
        HTTP.Body.json(WeaviateContracts.API.Schema.Shards.Request.Update.self)
    }
}

extension WeaviateContracts.API.Schema.Shards {
    public enum Request {}
}

extension WeaviateContracts.API.Schema.Shards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var tenant: String?

        public init(tenant: String? = nil) {
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Schema.Shards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: String?

        public init(status: String? = nil) {
            self.status = status
        }
    }
}
