public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Replication.Replicate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ForceDelete: ForceDelete.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WeaviateContracts.API.Replication.Replicate.ForceDelete.Request.Create) async throws(Weaviate.Failure) -> Weaviate.ReplicationReplicateForceDeleteResponse
        }
    }
}

extension WeaviateContracts.API.Replication.Replicate.ForceDelete: HTTP.Interface {}

extension WeaviateContracts.API.Replication.Replicate.ForceDelete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/replication/replicate/force-delete"
        HTTP.Body.json(WeaviateContracts.API.Replication.Replicate.ForceDelete.Request.Create.self)
    }
}

extension WeaviateContracts.API.Replication.Replicate.ForceDelete {
    public enum Request {}
}

extension WeaviateContracts.API.Replication.Replicate.ForceDelete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var collection: String?
        public var shard: String?
        public var node: String?
        @Named("dryRun")
        public var dryRun: Bool?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, collection: String? = nil, shard: String? = nil, node: String? = nil, dryRun: Bool? = nil) {
            self.id = id
            self.collection = collection
            self.shard = shard
            self.node = node
            self.dryRun = dryRun
        }
    }
}
