public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Weaviate.Failure) -> [Weaviate.Namespace]
            func get(namespaceId: String) async throws(Weaviate.Failure) -> Weaviate.Namespace
            func create(namespaceId: String, _ request: WeaviateContracts.API.Namespaces.Request.Create) async throws(Weaviate.Failure) -> Weaviate.Namespace
            func update(namespaceId: String, _ request: WeaviateContracts.API.Namespaces.Request.Update) async throws(Weaviate.Failure) -> Weaviate.Namespace
            func delete(namespaceId: String) async throws(Weaviate.Failure)
            func suspend(namespaceId: String) async throws(Weaviate.Failure)
            func resume(namespaceId: String) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Namespaces: HTTP.Interface {}

extension WeaviateContracts.API.Namespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/namespaces"
    }
}

extension WeaviateContracts.API.Namespaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/namespaces"
        \.namespaceId
    }
}

extension WeaviateContracts.API.Namespaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/namespaces"
        \.namespaceId
        HTTP.Body.json(WeaviateContracts.API.Namespaces.Request.Create.self)
    }
}

extension WeaviateContracts.API.Namespaces.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/namespaces"
        \.namespaceId
        HTTP.Body.json(WeaviateContracts.API.Namespaces.Request.Update.self)
    }
}

extension WeaviateContracts.API.Namespaces.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/namespaces"
        \.namespaceId
    }
}

extension WeaviateContracts.API.Namespaces.Suspend: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/namespaces"
        \.namespaceId
        "suspend"
    }
}

extension WeaviateContracts.API.Namespaces.Resume: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/namespaces"
        \.namespaceId
        "resume"
    }
}

extension WeaviateContracts.API.Namespaces {
    public enum Request {}
}

extension WeaviateContracts.API.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var homeNodes: [String]?
        public var homeNode: String?

        public init(homeNodes: [String]? = nil, homeNode: String? = nil) {
            self.homeNodes = homeNodes
            self.homeNode = homeNode
        }
    }
}

extension WeaviateContracts.API.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var homeNodes: [String]?
        public var homeNode: String?

        public init(homeNodes: [String]? = nil, homeNode: String? = nil) {
            self.homeNodes = homeNodes
            self.homeNode = homeNode
        }
    }
}
