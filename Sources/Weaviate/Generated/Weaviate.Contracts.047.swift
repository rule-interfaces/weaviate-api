import Coder_Macros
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
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schema: Schema.Interface, Sendable {
        public protocol Interface {
            var properties: WeaviateContracts.API.Schema.Properties { get }
            var indexes: WeaviateContracts.API.Schema.Indexes { get }
            var vectors: WeaviateContracts.API.Schema.Vectors { get }
            var shards: WeaviateContracts.API.Schema.Shards { get }
            var tenants: WeaviateContracts.API.Schema.Tenants { get }
            func get(_ headers: WeaviateContracts.API.Schema.Request.GetHeaders) async throws(Weaviate.Failure) -> Weaviate.Schema
            func create(_ request: WeaviateContracts.API.Schema.Request.Create) async throws(Weaviate.Failure) -> Weaviate.Class
            func get(className: String, _ headers: WeaviateContracts.API.Schema.Request.GetClassNameHeaders) async throws(Weaviate.Failure) -> Weaviate.Class
            func update(className: String, _ request: WeaviateContracts.API.Schema.Request.Update) async throws(Weaviate.Failure) -> Weaviate.Class
            func delete(className: String) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Schema: HTTP.Interface {}

extension WeaviateContracts.API.Schema.GetHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/schema"
        HTTP.Header.record(WeaviateContracts.API.Schema.Request.GetHeaders.self)
    }
}

extension WeaviateContracts.API.Schema.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/schema"
        HTTP.Body.json(WeaviateContracts.API.Schema.Request.Create.self)
    }
}

extension WeaviateContracts.API.Schema.GetClassName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/schema"
        \.className
        HTTP.Header.record(WeaviateContracts.API.Schema.Request.GetClassNameHeaders.self)
    }
}

extension WeaviateContracts.API.Schema.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/schema"
        \.className
        HTTP.Body.json(WeaviateContracts.API.Schema.Request.Update.self)
    }
}

extension WeaviateContracts.API.Schema.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/schema"
        \.className
    }
}

extension WeaviateContracts.API.Schema {
    public enum Request {}
}

extension WeaviateContracts.API.Schema.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var consistency: Bool?

        public init(consistency: Bool? = nil) {
            self.consistency = consistency
        }
    }
}

extension WeaviateContracts.API.Schema.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var `class`: String?
        @Named("vectorConfig")
        public var vectorConfig: [String: Weaviate.VectorConfig]?
        @Named("vectorIndexType")
        public var vectorIndexType: String?
        @Named("vectorIndexConfig")
        public var vectorIndexConfig: JSON?
        @Named("shardingConfig")
        public var shardingConfig: JSON?
        @Named("replicationConfig")
        public var replicationConfig: Weaviate.ReplicationConfig?
        @Named("invertedIndexConfig")
        public var invertedIndexConfig: Weaviate.InvertedIndexConfig?
        @Named("multiTenancyConfig")
        public var multiTenancyConfig: Weaviate.MultiTenancyConfig?
        @Named("objectTtlConfig")
        public var objectTtlConfig: Weaviate.ObjectTtlConfig?
        public var vectorizer: String?
        @Named("moduleConfig")
        public var moduleConfig: JSON?
        public var description: String?
        public var properties: [Weaviate.Property]?

        public init(
            class: String? = nil,
            vectorConfig: [String: Weaviate.VectorConfig]? = nil,
            vectorIndexType: String? = nil,
            vectorIndexConfig: JSON? = nil,
            shardingConfig: JSON? = nil,
            replicationConfig: Weaviate.ReplicationConfig? = nil,
            invertedIndexConfig: Weaviate.InvertedIndexConfig? = nil,
            multiTenancyConfig: Weaviate.MultiTenancyConfig? = nil,
            objectTtlConfig: Weaviate.ObjectTtlConfig? = nil,
            vectorizer: String? = nil,
            moduleConfig: JSON? = nil,
            description: String? = nil,
            properties: [Weaviate.Property]? = nil
        ) {
            self.`class` = `class`
            self.vectorConfig = vectorConfig
            self.vectorIndexType = vectorIndexType
            self.vectorIndexConfig = vectorIndexConfig
            self.shardingConfig = shardingConfig
            self.replicationConfig = replicationConfig
            self.invertedIndexConfig = invertedIndexConfig
            self.multiTenancyConfig = multiTenancyConfig
            self.objectTtlConfig = objectTtlConfig
            self.vectorizer = vectorizer
            self.moduleConfig = moduleConfig
            self.description = description
            self.properties = properties
        }
    }
}

extension WeaviateContracts.API.Schema.Request {
    public struct GetClassNameHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var consistency: Bool?

        public init(consistency: Bool? = nil) {
            self.consistency = consistency
        }
    }
}

extension WeaviateContracts.API.Schema.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var `class`: String?
        @Named("vectorConfig")
        public var vectorConfig: [String: Weaviate.VectorConfig]?
        @Named("vectorIndexType")
        public var vectorIndexType: String?
        @Named("vectorIndexConfig")
        public var vectorIndexConfig: JSON?
        @Named("shardingConfig")
        public var shardingConfig: JSON?
        @Named("replicationConfig")
        public var replicationConfig: Weaviate.ReplicationConfig?
        @Named("invertedIndexConfig")
        public var invertedIndexConfig: Weaviate.InvertedIndexConfig?
        @Named("multiTenancyConfig")
        public var multiTenancyConfig: Weaviate.MultiTenancyConfig?
        @Named("objectTtlConfig")
        public var objectTtlConfig: Weaviate.ObjectTtlConfig?
        public var vectorizer: String?
        @Named("moduleConfig")
        public var moduleConfig: JSON?
        public var description: String?
        public var properties: [Weaviate.Property]?

        public init(
            class: String? = nil,
            vectorConfig: [String: Weaviate.VectorConfig]? = nil,
            vectorIndexType: String? = nil,
            vectorIndexConfig: JSON? = nil,
            shardingConfig: JSON? = nil,
            replicationConfig: Weaviate.ReplicationConfig? = nil,
            invertedIndexConfig: Weaviate.InvertedIndexConfig? = nil,
            multiTenancyConfig: Weaviate.MultiTenancyConfig? = nil,
            objectTtlConfig: Weaviate.ObjectTtlConfig? = nil,
            vectorizer: String? = nil,
            moduleConfig: JSON? = nil,
            description: String? = nil,
            properties: [Weaviate.Property]? = nil
        ) {
            self.`class` = `class`
            self.vectorConfig = vectorConfig
            self.vectorIndexType = vectorIndexType
            self.vectorIndexConfig = vectorIndexConfig
            self.shardingConfig = shardingConfig
            self.replicationConfig = replicationConfig
            self.invertedIndexConfig = invertedIndexConfig
            self.multiTenancyConfig = multiTenancyConfig
            self.objectTtlConfig = objectTtlConfig
            self.vectorizer = vectorizer
            self.moduleConfig = moduleConfig
            self.description = description
            self.properties = properties
        }
    }
}

extension WeaviateContracts.API.Schema.Request.GetHeaders {
    public static var names: [String] { ["consistency"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(consistency: values.consistency)
    }

    public var values: Values { .init(consistency: consistency) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension WeaviateContracts.API.Schema.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var consistency: Bool?

        public init(consistency: Bool? = nil) {
            self.consistency = consistency
        }
    }
}

extension WeaviateContracts.API.Schema.Request.GetClassNameHeaders {
    public static var names: [String] { ["consistency"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(consistency: values.consistency)
    }

    public var values: Values { .init(consistency: consistency) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension WeaviateContracts.API.Schema.Request.GetClassNameHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var consistency: Bool?

        public init(consistency: Bool? = nil) {
            self.consistency = consistency
        }
    }
}
