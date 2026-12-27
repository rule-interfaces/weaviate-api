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

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aliases: Aliases.Interface, Sendable {
        public protocol Interface {
            func list(_ query: WeaviateContracts.API.Aliases.Request.ListQuery) async throws(Weaviate.Failure) -> Weaviate.AliasResponse
            func create(_ request: WeaviateContracts.API.Aliases.Request.Create) async throws(Weaviate.Failure) -> Weaviate.Alias
            func get(aliasName: String) async throws(Weaviate.Failure) -> Weaviate.Alias
            func replace(aliasName: String, _ request: WeaviateContracts.API.Aliases.Request.Replace) async throws(Weaviate.Failure) -> Weaviate.Alias
            func delete(aliasName: String) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Aliases: HTTP.Interface {}

extension WeaviateContracts.API.Aliases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/aliases"
        HTTP.Query.form(WeaviateContracts.API.Aliases.Request.ListQuery.self)
    }
}

extension WeaviateContracts.API.Aliases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/aliases"
        HTTP.Body.json(WeaviateContracts.API.Aliases.Request.Create.self)
    }
}

extension WeaviateContracts.API.Aliases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/aliases"
        \.aliasName
    }
}

extension WeaviateContracts.API.Aliases.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/aliases"
        \.aliasName
        HTTP.Body.json(WeaviateContracts.API.Aliases.Request.Replace.self)
    }
}

extension WeaviateContracts.API.Aliases.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/aliases"
        \.aliasName
    }
}

extension WeaviateContracts.API.Aliases {
    public enum Request {}
}

extension WeaviateContracts.API.Aliases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var `class`: String?

        public init(class: String? = nil) {
            self.`class` = `class`
        }
    }
}

extension WeaviateContracts.API.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        public var `class`: String?

        public init(alias: String? = nil, class: String? = nil) {
            self.alias = alias
            self.`class` = `class`
        }
    }
}

extension WeaviateContracts.API.Aliases.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var `class`: String?

        public init(class: String? = nil) {
            self.`class` = `class`
        }
    }
}
