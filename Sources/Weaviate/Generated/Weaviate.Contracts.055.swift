import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Weaviate_Types

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nodes: Nodes.Interface, Sendable {
        public protocol Interface {
            func get(_ query: WeaviateContracts.API.Nodes.Request.GetQuery) async throws(Weaviate.Failure) -> Weaviate.NodesStatusResponse
            func get(className: String, _ query: WeaviateContracts.API.Nodes.Request.GetClassNameQuery) async throws(Weaviate.Failure) -> Weaviate.NodesStatusResponse
        }
    }
}

extension WeaviateContracts.API.Nodes: HTTP.Interface {}

extension WeaviateContracts.API.Nodes.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/nodes"
        HTTP.Query.form(WeaviateContracts.API.Nodes.Request.GetQuery.self)
    }
}

extension WeaviateContracts.API.Nodes.GetClassName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/nodes"
        \.className
        HTTP.Query.form(WeaviateContracts.API.Nodes.Request.GetClassNameQuery.self)
    }
}

extension WeaviateContracts.API.Nodes {
    public enum Request {}
}

extension WeaviateContracts.API.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var output: String?

        public init(output: String? = nil) {
            self.output = output
        }
    }
}

extension WeaviateContracts.API.Nodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetClassNameQuery: Hashable, Sendable, Form.Coded {
        @Named("shardName")
        public var shardName: String?
        public var output: String?

        public init(shardName: String? = nil, output: String? = nil) {
            self.shardName = shardName
            self.output = output
        }
    }
}
