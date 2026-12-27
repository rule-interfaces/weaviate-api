public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributedTask: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var version: Int64?
        public var status: String?
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("finishedAt")
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("finishedNodes")
        public var finishedNodes: [String]?
        public var error: String?
        public var payload: JSON?
        @Named("unitSummary")
        public var unitSummary: Weaviate.DistributedTaskUnitSummary?

        public init(
            id: String? = nil,
            version: Int64? = nil,
            status: String? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finishedNodes: [String]? = nil,
            error: String? = nil,
            payload: JSON? = nil,
            unitSummary: Weaviate.DistributedTaskUnitSummary? = nil
        ) {
            self.id = id
            self.version = version
            self.status = status
            self.startedAt = startedAt
            self.finishedAt = finishedAt
            self.finishedNodes = finishedNodes
            self.error = error
            self.payload = payload
            self.unitSummary = unitSummary
        }
    }
}
