import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregateResponse: Hashable, Sendable, JSON.Coded {
        @Named("tookMs")
        public var tookMs: Int64
        public var count: Int64?
        public var groups: [Weaviate.AggregateGroup]?

        public init(tookMs: Int64, count: Int64? = nil, groups: [Weaviate.AggregateGroup]? = nil) {
            self.tookMs = tookMs
            self.count = count
            self.groups = groups
        }
    }
}
