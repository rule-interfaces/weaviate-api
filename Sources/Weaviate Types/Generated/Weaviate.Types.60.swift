public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClassificationMeta: Hashable, Sendable, JSON.Coded {
        public var started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var count: Int64?
        @Named("countSucceeded")
        public var countSucceeded: Int64?
        @Named("countFailed")
        public var countFailed: Int64?

        public init(
            started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            count: Int64? = nil,
            countSucceeded: Int64? = nil,
            countFailed: Int64? = nil
        ) {
            self.started = started
            self.completed = completed
            self.count = count
            self.countSucceeded = countSucceeded
            self.countFailed = countFailed
        }
    }
}
