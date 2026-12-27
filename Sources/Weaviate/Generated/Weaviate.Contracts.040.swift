public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Schema.Properties {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Index: Index.Interface, Sendable {
        public protocol Interface {
            func upsert(
                className: String,
                propertyName: String,
                indexName: String,
                _ query: WeaviateContracts.API.Schema.Properties.Index.Request.UpsertQuery,
                _ request: WeaviateContracts.API.Schema.Properties.Index.Request.Upsert
            ) async throws(Weaviate.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Weaviate.IndexUpdateResponse>
            func delete(className: String, propertyName: String, indexName: String) async throws(Weaviate.Failure)
            func rebuild(
                className: String,
                propertyName: String,
                indexName: String,
                _ query: WeaviateContracts.API.Schema.Properties.Index.Request.RebuildQuery
            ) async throws(Weaviate.Failure) -> Weaviate.IndexUpdateResponse
            func cancel(className: String, propertyName: String, indexName: String) async throws(Weaviate.Failure) -> Weaviate.IndexUpdateResponse
        }
    }
}

extension WeaviateContracts.API.Schema.Properties.Index: HTTP.Interface {}

extension WeaviateContracts.API.Schema.Properties.Index.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/schema"
        \.className
        "properties"
        \.propertyName
        "index"
        \.indexName
        HTTP.Query.form(WeaviateContracts.API.Schema.Properties.Index.Request.UpsertQuery.self)
        HTTP.Body.json(WeaviateContracts.API.Schema.Properties.Index.Request.Upsert.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Weaviate.IndexUpdateResponse.Codec>>, Weaviate.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Weaviate.IndexUpdateResponse.coder)), or: Weaviate.Failure.refusal)
    }
}

extension WeaviateContracts.API.Schema.Properties.Index.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/schema"
        \.className
        "properties"
        \.propertyName
        "index"
        \.indexName
    }
}

extension WeaviateContracts.API.Schema.Properties.Index.Rebuild: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/schema"
        \.className
        "properties"
        \.propertyName
        "index"
        \.indexName
        "rebuild"
        HTTP.Query.form(WeaviateContracts.API.Schema.Properties.Index.Request.RebuildQuery.self)
    }
}

extension WeaviateContracts.API.Schema.Properties.Index.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/schema"
        \.className
        "properties"
        \.propertyName
        "index"
        \.indexName
        "cancel"
    }
}

extension WeaviateContracts.API.Schema.Properties.Index {
    public enum Request {}
}

extension WeaviateContracts.API.Schema.Properties.Index.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertQuery: Hashable, Sendable, Form.Coded {
        public var tenants: Weaviate.Joined<String>?

        public init(tenants: Weaviate.Joined<String>? = nil) {
            self.tenants = tenants
        }
    }
}

extension WeaviateContracts.API.Schema.Properties.Index.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var tokenization: String?
        public var algorithm: String?

        public init(tokenization: String? = nil, algorithm: String? = nil) {
            self.tokenization = tokenization
            self.algorithm = algorithm
        }
    }
}

extension WeaviateContracts.API.Schema.Properties.Index.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RebuildQuery: Hashable, Sendable, Form.Coded {
        public var tenants: Weaviate.Joined<String>?

        public init(tenants: Weaviate.Joined<String>? = nil) {
            self.tenants = tenants
        }
    }
}
