public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributedTaskUnitSummary: Hashable, Sendable, JSON.Coded {
        public var counts: [String: Int64]?

        public init(counts: [String: Int64]? = nil) {
            self.counts = counts
        }
    }
}
