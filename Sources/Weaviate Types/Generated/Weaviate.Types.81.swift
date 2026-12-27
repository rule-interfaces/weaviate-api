import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeStatus: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var status: Weaviate.NodeStatus.Status?
        public var version: String?
        @Named("gitHash")
        public var gitHash: String?
        public var stats: Weaviate.NodeStats?
        @Named("batchStats")
        public var batchStats: Weaviate.BatchStats?
        public var shards: [Weaviate.NodeShardStatus]?
        @Named("operationalMode")
        public var operationalMode: Weaviate.NodeStatus.OperationalMode?

        public init(
            name: String? = nil,
            status: Weaviate.NodeStatus.Status? = nil,
            version: String? = nil,
            gitHash: String? = nil,
            stats: Weaviate.NodeStats? = nil,
            batchStats: Weaviate.BatchStats? = nil,
            shards: [Weaviate.NodeShardStatus]? = nil,
            operationalMode: Weaviate.NodeStatus.OperationalMode? = nil
        ) {
            self.name = name
            self.status = status
            self.version = version
            self.gitHash = gitHash
            self.stats = stats
            self.batchStats = batchStats
            self.shards = shards
            self.operationalMode = operationalMode
        }
    }
}

extension Weaviate.NodeStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HEALTHY": .healthy
            case "UNHEALTHY": .unhealthy
            case "UNAVAILABLE": .unavailable
            case "TIMEOUT": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .healthy: "HEALTHY"
        case .unhealthy: "UNHEALTHY"
        case .unavailable: "UNAVAILABLE"
        case .timeout: "TIMEOUT"
        case .other(let value): value
        }
    }
}

extension Weaviate.NodeStatus.OperationalMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ReadWrite": .readWrite
            case "WriteOnly": .writeOnly
            case "ReadOnly": .readOnly
            case "ScaleOut": .scaleOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readWrite: "ReadWrite"
        case .writeOnly: "WriteOnly"
        case .readOnly: "ReadOnly"
        case .scaleOut: "ScaleOut"
        case .other(let value): value
        }
    }
}

extension Weaviate.NodeStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case healthy
        case unhealthy
        case unavailable
        case timeout
        case other(String)
    }
}

extension Weaviate.NodeStatus {
    public enum OperationalMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readWrite
        case writeOnly
        case readOnly
        case scaleOut
        case other(String)
    }
}
