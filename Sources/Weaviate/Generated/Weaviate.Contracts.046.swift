public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Weaviate_Types

extension WeaviateContracts.API.Schema {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tenants: Tenants.Interface, Sendable {
        public protocol Interface {
            func list(className: String, _ headers: WeaviateContracts.API.Schema.Tenants.Request.ListHeaders) async throws(Weaviate.Failure) -> [Weaviate.Tenant]
            func create(className: String, _ request: [Weaviate.Tenant]) async throws(Weaviate.Failure) -> [Weaviate.Tenant]
            func update(className: String, _ request: [Weaviate.Tenant]) async throws(Weaviate.Failure) -> [Weaviate.Tenant]
            func delete(className: String, _ request: [String]) async throws(Weaviate.Failure)
            func get(className: String, tenantName: String, _ headers: WeaviateContracts.API.Schema.Tenants.Request.GetHeaders) async throws(Weaviate.Failure) -> Weaviate.Tenant
            func head(className: String, tenantName: String, _ headers: WeaviateContracts.API.Schema.Tenants.Request.HeadHeaders) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Schema.Tenants: HTTP.Interface {}

extension WeaviateContracts.API.Schema.Tenants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/schema"
        \.className
        "tenants"
        HTTP.Header.record(WeaviateContracts.API.Schema.Tenants.Request.ListHeaders.self)
    }
}

extension WeaviateContracts.API.Schema.Tenants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/schema"
        \.className
        "tenants"
        HTTP.Body.json([Weaviate.Tenant].self)
    }
}

extension WeaviateContracts.API.Schema.Tenants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/schema"
        \.className
        "tenants"
        HTTP.Body.json([Weaviate.Tenant].self)
    }
}

extension WeaviateContracts.API.Schema.Tenants.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/schema"
        \.className
        "tenants"
        HTTP.Body.json([String].self)
    }
}

extension WeaviateContracts.API.Schema.Tenants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/schema"
        \.className
        "tenants"
        \.tenantName
        HTTP.Header.record(WeaviateContracts.API.Schema.Tenants.Request.GetHeaders.self)
    }
}

extension WeaviateContracts.API.Schema.Tenants.Head: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "v1/schema"
        \.className
        "tenants"
        \.tenantName
        HTTP.Header.record(WeaviateContracts.API.Schema.Tenants.Request.HeadHeaders.self)
    }
}

extension WeaviateContracts.API.Schema.Tenants {
    public enum Request {}
}

extension WeaviateContracts.API.Schema.Tenants.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var consistency: Bool?

        public init(consistency: Bool? = nil) {
            self.consistency = consistency
        }
    }
}

extension WeaviateContracts.API.Schema.Tenants.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var consistency: Bool?

        public init(consistency: Bool? = nil) {
            self.consistency = consistency
        }
    }
}

extension WeaviateContracts.API.Schema.Tenants.Request {
    public struct HeadHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var consistency: Bool?

        public init(consistency: Bool? = nil) {
            self.consistency = consistency
        }
    }
}

extension WeaviateContracts.API.Schema.Tenants.Request.ListHeaders {
    public static var names: [String] { ["consistency"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(consistency: values.consistency)
    }

    public var values: Values { .init(consistency: consistency) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension WeaviateContracts.API.Schema.Tenants.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var consistency: Bool?

        public init(consistency: Bool? = nil) {
            self.consistency = consistency
        }
    }
}

extension WeaviateContracts.API.Schema.Tenants.Request.GetHeaders {
    public static var names: [String] { ["consistency"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(consistency: values.consistency)
    }

    public var values: Values { .init(consistency: consistency) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension WeaviateContracts.API.Schema.Tenants.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var consistency: Bool?

        public init(consistency: Bool? = nil) {
            self.consistency = consistency
        }
    }
}

extension WeaviateContracts.API.Schema.Tenants.Request.HeadHeaders {
    public static var names: [String] { ["consistency"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(consistency: values.consistency)
    }

    public var values: Values { .init(consistency: consistency) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension WeaviateContracts.API.Schema.Tenants.Request.HeadHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var consistency: Bool?

        public init(consistency: Bool? = nil) {
            self.consistency = consistency
        }
    }
}
