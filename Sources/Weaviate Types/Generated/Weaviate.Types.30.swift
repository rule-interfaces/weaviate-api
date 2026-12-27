public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopwordConfig: Hashable, Sendable, JSON.Coded {
        public var preset: String?
        public var additions: [String]?
        public var removals: [String]?

        public init(preset: String? = nil, additions: [String]? = nil, removals: [String]? = nil) {
            self.preset = preset
            self.additions = additions
            self.removals = removals
        }
    }
}
