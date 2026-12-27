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

extension WeaviateContracts.API.Replication {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rebalance: Rebalance.Interface, Sendable {
        public protocol Interface {
            var stop: WeaviateContracts.API.Replication.Rebalance.Stop { get }
            var approve: WeaviateContracts.API.Replication.Rebalance.Approve { get }
            func get(_ headers: WeaviateContracts.API.Replication.Rebalance.Request.GetHeaders) async throws(Weaviate.Failure) -> Weaviate.ReplicationRebalancePlan
            func create(_ request: WeaviateContracts.API.Replication.Rebalance.Request.Create) async throws(Weaviate.Failure) -> Weaviate.ReplicationRebalanceCreateResponse
            func delete() async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Replication.Rebalance: HTTP.Interface {}

extension WeaviateContracts.API.Replication.Rebalance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/replication/rebalance"
        HTTP.Header.record(WeaviateContracts.API.Replication.Rebalance.Request.GetHeaders.self)
    }
}

extension WeaviateContracts.API.Replication.Rebalance.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/replication/rebalance"
        HTTP.Body.json(WeaviateContracts.API.Replication.Rebalance.Request.Create.self)
    }
}

extension WeaviateContracts.API.Replication.Rebalance.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/replication/rebalance"
    }
}

extension WeaviateContracts.API.Replication.Rebalance {
    public enum Request {}
}

extension WeaviateContracts.API.Replication.Rebalance.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var consistency: Bool?

        public init(consistency: Bool? = nil) {
            self.consistency = consistency
        }
    }
}

extension WeaviateContracts.API.Replication.Rebalance.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sourceNodes")
        public var sourceNodes: [String]?
        @Named("targetNodes")
        public var targetNodes: [String]?
        public var collections: [String]?

        public init(sourceNodes: [String]? = nil, targetNodes: [String]? = nil, collections: [String]? = nil) {
            self.sourceNodes = sourceNodes
            self.targetNodes = targetNodes
            self.collections = collections
        }
    }
}

extension WeaviateContracts.API.Replication.Rebalance.Request.GetHeaders {
    public static var names: [String] { ["consistency"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(consistency: values.consistency)
    }

    public var values: Values { .init(consistency: consistency) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension WeaviateContracts.API.Replication.Rebalance.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var consistency: Bool?

        public init(consistency: Bool? = nil) {
            self.consistency = consistency
        }
    }
}
