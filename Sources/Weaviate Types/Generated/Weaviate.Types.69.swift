import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationReplicateDetailsReplicaStatus: Hashable, Sendable, JSON.Coded {
        public var state: Weaviate.ReplicationReplicateDetailsReplicaStatus.State?
        @Named("whenStartedUnixMs")
        public var whenStartedUnixMs: Int64?
        public var errors: [Weaviate.ReplicationReplicateDetailsReplicaStatusError]?

        public init(state: Weaviate.ReplicationReplicateDetailsReplicaStatus.State? = nil, whenStartedUnixMs: Int64? = nil, errors: [Weaviate.ReplicationReplicateDetailsReplicaStatusError]? = nil) {
            self.state = state
            self.whenStartedUnixMs = whenStartedUnixMs
            self.errors = errors
        }
    }
}

extension Weaviate.ReplicationReplicateDetailsReplicaStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REGISTERED": .registered
            case "HYDRATING": .hydrating
            case "FINALIZING": .finalizing
            case "INTEGRATING": .integrating
            case "DEHYDRATING": .dehydrating
            case "READY": .ready
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .registered: "REGISTERED"
        case .hydrating: "HYDRATING"
        case .finalizing: "FINALIZING"
        case .integrating: "INTEGRATING"
        case .dehydrating: "DEHYDRATING"
        case .ready: "READY"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Weaviate.ReplicationReplicateDetailsReplicaStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case registered
        case hydrating
        case finalizing
        case integrating
        case dehydrating
        case ready
        case cancelled
        case other(String)
    }
}
