public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardStatus: Hashable, Sendable, JSON.Coded {
        public var status: String?

        public init(status: String? = nil) {
            self.status = status
        }
    }
}
