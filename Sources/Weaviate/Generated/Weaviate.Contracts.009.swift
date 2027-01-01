public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Replication {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scale: Scale.Interface, Sendable {
        public protocol Interface {
            func get(_ query: WeaviateContracts.API.Replication.Scale.Request.GetQuery) async throws(Weaviate.Failure) -> Weaviate.ReplicationScalePlan
            func create(_ request: WeaviateContracts.API.Replication.Scale.Request.Create) async throws(Weaviate.Failure) -> Weaviate.ReplicationScaleApplyResponse
        }
    }
}

extension WeaviateContracts.API.Replication.Scale: HTTP.Interface {}

extension WeaviateContracts.API.Replication.Scale.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/replication/scale"
        HTTP.Query.form(WeaviateContracts.API.Replication.Scale.Request.GetQuery.self)
    }
}

extension WeaviateContracts.API.Replication.Scale.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/replication/scale"
        HTTP.Body.json(WeaviateContracts.API.Replication.Scale.Request.Create.self)
    }
}

extension WeaviateContracts.API.Replication.Scale {
    public enum Request {}
}

extension WeaviateContracts.API.Replication.Scale.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var collection: String
        @Named("replicationFactor")
        public var replicationFactor: Int64

        public init(collection: String, replicationFactor: Int64) {
            self.collection = collection
            self.replicationFactor = replicationFactor
        }
    }
}

extension WeaviateContracts.API.Replication.Scale.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("planId")
        public var planId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var collection: String
        @Named("shardScaleActions")
        public var shardScaleActions: [String: WeaviateContracts.API.Replication.Scale.Request.Create.ShardScaleActions]

        public init(planId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, collection: String, shardScaleActions: [String: WeaviateContracts.API.Replication.Scale.Request.Create.ShardScaleActions]) {
            self.planId = planId
            self.collection = collection
            self.shardScaleActions = shardScaleActions
        }
    }
}

extension WeaviateContracts.API.Replication.Scale.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardScaleActions: Hashable, Sendable, JSON.Coded {
        @Named("removeNodes")
        public var removeNodes: [String]?
        @Named("addNodes")
        public var addNodes: [String: String?]?

        public init(removeNodes: [String]? = nil, addNodes: [String: String?]? = nil) {
            self.removeNodes = removeNodes
            self.addNodes = addNodes
        }
    }
}
