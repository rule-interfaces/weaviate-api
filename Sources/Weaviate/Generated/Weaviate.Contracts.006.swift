import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Weaviate_Types

extension WeaviateContracts.API.Replication.Replicate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func get(_ query: WeaviateContracts.API.Replication.Replicate.List.Request.GetQuery) async throws(Weaviate.Failure) -> [Weaviate.ReplicationReplicateDetailsReplicaResponse]
        }
    }
}

extension WeaviateContracts.API.Replication.Replicate.List: HTTP.Interface {}

extension WeaviateContracts.API.Replication.Replicate.List.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/replication/replicate/list"
        HTTP.Query.form(WeaviateContracts.API.Replication.Replicate.List.Request.GetQuery.self)
    }
}

extension WeaviateContracts.API.Replication.Replicate.List {
    public enum Request {}
}

extension WeaviateContracts.API.Replication.Replicate.List.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("targetNode")
        public var targetNode: String?
        public var collection: String?
        public var shard: String?
        @Named("includeHistory")
        public var includeHistory: Bool?

        public init(targetNode: String? = nil, collection: String? = nil, shard: String? = nil, includeHistory: Bool? = nil) {
            self.targetNode = targetNode
            self.collection = collection
            self.shard = shard
            self.includeHistory = includeHistory
        }
    }
}
