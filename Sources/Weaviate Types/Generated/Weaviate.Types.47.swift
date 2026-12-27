public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alias: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        public var `class`: String?

        public init(alias: String? = nil, class: String? = nil) {
            self.alias = alias
            self.`class` = `class`
        }
    }
}
