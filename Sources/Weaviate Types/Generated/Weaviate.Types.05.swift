public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationScalePlan: Hashable, Sendable, JSON.Coded {
        @Named("planId")
        public var planId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var collection: String
        @Named("shardScaleActions")
        public var shardScaleActions: [String: Weaviate.ReplicationScalePlan.ShardScaleActions]

        public init(planId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, collection: String, shardScaleActions: [String: Weaviate.ReplicationScalePlan.ShardScaleActions]) {
            self.planId = planId
            self.collection = collection
            self.shardScaleActions = shardScaleActions
        }
    }
}

extension Weaviate.ReplicationScalePlan {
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
