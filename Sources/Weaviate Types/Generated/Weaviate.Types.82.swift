import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Statistics: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var status: Weaviate.Statistics.Status?
        public var bootstrapped: Bool?
        @Named("dbLoaded")
        public var dbLoaded: Bool?
        @Named("initialLastAppliedIndex")
        public var initialLastAppliedIndex: Double?
        @Named("lastAppliedIndex")
        public var lastAppliedIndex: Double?
        @Named("isVoter")
        public var isVoter: Bool?
        @Named("leaderId")
        public var leaderId: JSON?
        @Named("leaderAddress")
        public var leaderAddress: JSON?
        public var open: Bool?
        public var ready: Bool?
        public var candidates: JSON?
        public var raft: Weaviate.RaftStatistics?

        public init(
            name: String? = nil,
            status: Weaviate.Statistics.Status? = nil,
            bootstrapped: Bool? = nil,
            dbLoaded: Bool? = nil,
            initialLastAppliedIndex: Double? = nil,
            lastAppliedIndex: Double? = nil,
            isVoter: Bool? = nil,
            leaderId: JSON? = nil,
            leaderAddress: JSON? = nil,
            open: Bool? = nil,
            ready: Bool? = nil,
            candidates: JSON? = nil,
            raft: Weaviate.RaftStatistics? = nil
        ) {
            self.name = name
            self.status = status
            self.bootstrapped = bootstrapped
            self.dbLoaded = dbLoaded
            self.initialLastAppliedIndex = initialLastAppliedIndex
            self.lastAppliedIndex = lastAppliedIndex
            self.isVoter = isVoter
            self.leaderId = leaderId
            self.leaderAddress = leaderAddress
            self.open = open
            self.ready = ready
            self.candidates = candidates
            self.raft = raft
        }
    }
}

extension Weaviate.Statistics.Status {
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

extension Weaviate.Statistics {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case healthy
        case unhealthy
        case unavailable
        case timeout
        case other(String)
    }
}
