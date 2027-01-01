public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregateGroupedBy: Hashable, Sendable, JSON.Coded {
        public var path: [String]
        public var value: JSON

        public init(path: [String], value: JSON) {
            self.path = path
            self.value = value
        }
    }
}
