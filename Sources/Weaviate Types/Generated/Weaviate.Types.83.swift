import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregateGroup: Hashable, Sendable, JSON.Coded {
        @Named("groupedBy")
        public var groupedBy: Weaviate.AggregateGroupedBy
        public var count: Int64

        public init(groupedBy: Weaviate.AggregateGroupedBy, count: Int64) {
            self.groupedBy = groupedBy
            self.count = count
        }
    }
}
