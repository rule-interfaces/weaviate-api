import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RaftStatistics: Hashable, Sendable, JSON.Coded {
        @Named("appliedIndex")
        public var appliedIndex: String?
        @Named("commitIndex")
        public var commitIndex: String?
        @Named("fsmPending")
        public var fsmPending: String?
        @Named("lastContact")
        public var lastContact: String?
        @Named("lastLogIndex")
        public var lastLogIndex: String?
        @Named("lastLogTerm")
        public var lastLogTerm: String?
        @Named("lastSnapshotIndex")
        public var lastSnapshotIndex: String?
        @Named("lastSnapshotTerm")
        public var lastSnapshotTerm: String?
        @Named("latestConfiguration")
        public var latestConfiguration: JSON?
        @Named("latestConfigurationIndex")
        public var latestConfigurationIndex: String?
        @Named("numPeers")
        public var numPeers: String?
        @Named("protocolVersion")
        public var protocolVersion: String?
        @Named("protocolVersionMax")
        public var protocolVersionMax: String?
        @Named("protocolVersionMin")
        public var protocolVersionMin: String?
        @Named("snapshotVersionMax")
        public var snapshotVersionMax: String?
        @Named("snapshotVersionMin")
        public var snapshotVersionMin: String?
        public var state: String?
        public var term: String?

        public init(
            appliedIndex: String? = nil,
            commitIndex: String? = nil,
            fsmPending: String? = nil,
            lastContact: String? = nil,
            lastLogIndex: String? = nil,
            lastLogTerm: String? = nil,
            lastSnapshotIndex: String? = nil,
            lastSnapshotTerm: String? = nil,
            latestConfiguration: JSON? = nil,
            latestConfigurationIndex: String? = nil,
            numPeers: String? = nil,
            protocolVersion: String? = nil,
            protocolVersionMax: String? = nil,
            protocolVersionMin: String? = nil,
            snapshotVersionMax: String? = nil,
            snapshotVersionMin: String? = nil,
            state: String? = nil,
            term: String? = nil
        ) {
            self.appliedIndex = appliedIndex
            self.commitIndex = commitIndex
            self.fsmPending = fsmPending
            self.lastContact = lastContact
            self.lastLogIndex = lastLogIndex
            self.lastLogTerm = lastLogTerm
            self.lastSnapshotIndex = lastSnapshotIndex
            self.lastSnapshotTerm = lastSnapshotTerm
            self.latestConfiguration = latestConfiguration
            self.latestConfigurationIndex = latestConfigurationIndex
            self.numPeers = numPeers
            self.protocolVersion = protocolVersion
            self.protocolVersionMax = protocolVersionMax
            self.protocolVersionMin = protocolVersionMin
            self.snapshotVersionMax = snapshotVersionMax
            self.snapshotVersionMin = snapshotVersionMin
            self.state = state
            self.term = term
        }
    }
}
