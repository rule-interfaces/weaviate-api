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

extension WeaviateContracts.API.Replication {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShardingState: ShardingState.Interface, Sendable {
        public protocol Interface {
            func get(_ query: WeaviateContracts.API.Replication.ShardingState.Request.GetQuery) async throws(Weaviate.Failure) -> Weaviate.ReplicationShardingStateResponse
        }
    }
}

extension WeaviateContracts.API.Replication.ShardingState: HTTP.Interface {}

extension WeaviateContracts.API.Replication.ShardingState.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/replication/sharding-state"
        HTTP.Query.form(WeaviateContracts.API.Replication.ShardingState.Request.GetQuery.self)
    }
}

extension WeaviateContracts.API.Replication.ShardingState {
    public enum Request {}
}

extension WeaviateContracts.API.Replication.ShardingState.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var collection: String?
        public var shard: String?

        public init(collection: String? = nil, shard: String? = nil) {
            self.collection = collection
            self.shard = shard
        }
    }
}
