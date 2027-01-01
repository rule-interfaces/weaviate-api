import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationRebalancePlan: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var state: Weaviate.ReplicationRebalancePlan.State?
        @Named("createdAtUnixMs")
        public var createdAtUnixMs: Int64?
        @Named("measuredAtUnixMs")
        public var measuredAtUnixMs: Int64?
        public var reason: String?
        @Named("sourceNodes")
        public var sourceNodes: [String]?
        @Named("targetNodes")
        public var targetNodes: [String]?
        public var collections: [String]?
        public var nodes: [Weaviate.ReplicationRebalancePlan.Nodes]?
        public var baseline: [Weaviate.ReplicationRebalancePlan.Baseline]?
        public var goal: [Weaviate.ReplicationRebalancePlan.Goal]?
        public var moves: [Weaviate.ReplicationRebalancePlan.Moves]?
        @Named("moveCount")
        public var moveCount: Int64?
        @Named("estimatedBytes")
        public var estimatedBytes: Int64?
        @Named("planHash")
        public var planHash: String?
        @Named("approveBeforeUnixMs")
        public var approveBeforeUnixMs: Int64?
        public var drafting: [Weaviate.ReplicationRebalancePlan.Drafting]?

        public init(
            id: String? = nil,
            state: Weaviate.ReplicationRebalancePlan.State? = nil,
            createdAtUnixMs: Int64? = nil,
            measuredAtUnixMs: Int64? = nil,
            reason: String? = nil,
            sourceNodes: [String]? = nil,
            targetNodes: [String]? = nil,
            collections: [String]? = nil,
            nodes: [Weaviate.ReplicationRebalancePlan.Nodes]? = nil,
            baseline: [Weaviate.ReplicationRebalancePlan.Baseline]? = nil,
            goal: [Weaviate.ReplicationRebalancePlan.Goal]? = nil,
            moves: [Weaviate.ReplicationRebalancePlan.Moves]? = nil,
            moveCount: Int64? = nil,
            estimatedBytes: Int64? = nil,
            planHash: String? = nil,
            approveBeforeUnixMs: Int64? = nil,
            drafting: [Weaviate.ReplicationRebalancePlan.Drafting]? = nil
        ) {
            self.id = id
            self.state = state
            self.createdAtUnixMs = createdAtUnixMs
            self.measuredAtUnixMs = measuredAtUnixMs
            self.reason = reason
            self.sourceNodes = sourceNodes
            self.targetNodes = targetNodes
            self.collections = collections
            self.nodes = nodes
            self.baseline = baseline
            self.goal = goal
            self.moves = moves
            self.moveCount = moveCount
            self.estimatedBytes = estimatedBytes
            self.planHash = planHash
            self.approveBeforeUnixMs = approveBeforeUnixMs
            self.drafting = drafting
        }
    }
}

extension Weaviate.ReplicationRebalancePlan.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PLANNING": .planning
            case "PROPOSED": .proposed
            case "EXPIRED": .expired
            case "NOT_NEEDED": .notNeeded
            case "NO_ACCEPTABLE_PLAN": .noAcceptablePlan
            case "PLANNING_FAILED": .planningFailed
            case "RUNNING": .running
            case "STOPPING": .stopping
            case "STOPPED": .stopped
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .planning: "PLANNING"
        case .proposed: "PROPOSED"
        case .expired: "EXPIRED"
        case .notNeeded: "NOT_NEEDED"
        case .noAcceptablePlan: "NO_ACCEPTABLE_PLAN"
        case .planningFailed: "PLANNING_FAILED"
        case .running: "RUNNING"
        case .stopping: "STOPPING"
        case .stopped: "STOPPED"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Weaviate.ReplicationRebalancePlan.Drafting.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REPORTED": .reported
            case "DRAFTING": .drafting
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reported: "REPORTED"
        case .drafting: "DRAFTING"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Weaviate.ReplicationRebalancePlan.Drafting {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reported
        case drafting
        case failed
        case other(String)
    }
}

extension Weaviate.ReplicationRebalancePlan {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planning
        case proposed
        case expired
        case notNeeded
        case noAcceptablePlan
        case planningFailed
        case running
        case stopping
        case stopped
        case completed
        case failed
        case other(String)
    }
}

extension Weaviate.ReplicationRebalancePlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Nodes: Hashable, Sendable, JSON.Coded {
        public var node: String?
        @Named("diskTotalBytes")
        public var diskTotalBytes: Int64?
        @Named("diskAvailableBytes")
        public var diskAvailableBytes: Int64?
        @Named("diskWarningPercentage")
        public var diskWarningPercentage: Int64?
        @Named("memoryLimitBytes")
        public var memoryLimitBytes: Int64?
        @Named("replicationWorkers")
        public var replicationWorkers: Int64?
        public var error: String?

        public init(
            node: String? = nil,
            diskTotalBytes: Int64? = nil,
            diskAvailableBytes: Int64? = nil,
            diskWarningPercentage: Int64? = nil,
            memoryLimitBytes: Int64? = nil,
            replicationWorkers: Int64? = nil,
            error: String? = nil
        ) {
            self.node = node
            self.diskTotalBytes = diskTotalBytes
            self.diskAvailableBytes = diskAvailableBytes
            self.diskWarningPercentage = diskWarningPercentage
            self.memoryLimitBytes = memoryLimitBytes
            self.replicationWorkers = replicationWorkers
            self.error = error
        }
    }
}

extension Weaviate.ReplicationRebalancePlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Baseline: Hashable, Sendable, JSON.Coded {
        public var node: String?
        @Named("diskUtilisation")
        public var diskUtilisation: Double?
        @Named("replicaCount")
        public var replicaCount: Int64?

        public init(node: String? = nil, diskUtilisation: Double? = nil, replicaCount: Int64? = nil) {
            self.node = node
            self.diskUtilisation = diskUtilisation
            self.replicaCount = replicaCount
        }
    }
}

extension Weaviate.ReplicationRebalancePlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Goal: Hashable, Sendable, JSON.Coded {
        public var node: String?
        @Named("diskUtilisation")
        public var diskUtilisation: Double?
        @Named("replicaCount")
        public var replicaCount: Int64?

        public init(node: String? = nil, diskUtilisation: Double? = nil, replicaCount: Int64? = nil) {
            self.node = node
            self.diskUtilisation = diskUtilisation
            self.replicaCount = replicaCount
        }
    }
}

extension Weaviate.ReplicationRebalancePlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Moves: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var collection: String?
        public var shard: String?
        @Named("sourceNode")
        public var sourceNode: String?
        @Named("targetNode")
        public var targetNode: String?
        @Named("estimatedBytes")
        public var estimatedBytes: Int64?

        public init(id: String? = nil, collection: String? = nil, shard: String? = nil, sourceNode: String? = nil, targetNode: String? = nil, estimatedBytes: Int64? = nil) {
            self.id = id
            self.collection = collection
            self.shard = shard
            self.sourceNode = sourceNode
            self.targetNode = targetNode
            self.estimatedBytes = estimatedBytes
        }
    }
}

extension Weaviate.ReplicationRebalancePlan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drafting: Hashable, Sendable, JSON.Coded {
        public var node: String?
        public var status: Weaviate.ReplicationRebalancePlan.Drafting.Status?

        public init(node: String? = nil, status: Weaviate.ReplicationRebalancePlan.Drafting.Status? = nil) {
            self.node = node
            self.status = status
        }
    }
}
