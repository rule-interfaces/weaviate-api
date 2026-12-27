public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationReplicateDetailsReplicaResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var shard: String
        public var collection: String
        @Named("sourceNode")
        public var sourceNode: String
        @Named("targetNode")
        public var targetNode: String
        public var type: Weaviate.ReplicationReplicateDetailsReplicaResponse.TypeValue
        public var status: Weaviate.ReplicationReplicateDetailsReplicaStatus
        public var uncancelable: Bool?
        @Named("scheduledForCancel")
        public var scheduledForCancel: Bool?
        @Named("scheduledForDelete")
        public var scheduledForDelete: Bool?
        @Named("statusHistory")
        public var statusHistory: [Weaviate.ReplicationReplicateDetailsReplicaStatus]?
        @Named("whenStartedUnixMs")
        public var whenStartedUnixMs: Int64?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            shard: String,
            collection: String,
            sourceNode: String,
            targetNode: String,
            type: Weaviate.ReplicationReplicateDetailsReplicaResponse.TypeValue,
            status: Weaviate.ReplicationReplicateDetailsReplicaStatus,
            uncancelable: Bool? = nil,
            scheduledForCancel: Bool? = nil,
            scheduledForDelete: Bool? = nil,
            statusHistory: [Weaviate.ReplicationReplicateDetailsReplicaStatus]? = nil,
            whenStartedUnixMs: Int64? = nil
        ) {
            self.id = id
            self.shard = shard
            self.collection = collection
            self.sourceNode = sourceNode
            self.targetNode = targetNode
            self.type = type
            self.status = status
            self.uncancelable = uncancelable
            self.scheduledForCancel = scheduledForCancel
            self.scheduledForDelete = scheduledForDelete
            self.statusHistory = statusHistory
            self.whenStartedUnixMs = whenStartedUnixMs
        }
    }
}

extension Weaviate.ReplicationReplicateDetailsReplicaResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COPY": .copy
            case "MOVE": .move
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .copy: "COPY"
        case .move: "MOVE"
        case .other(let value): value
        }
    }
}

extension Weaviate.ReplicationReplicateDetailsReplicaResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case copy
        case move
        case other(String)
    }
}
