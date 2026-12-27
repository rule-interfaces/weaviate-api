public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AliasResponse: Hashable, Sendable, JSON.Coded {
        public var aliases: [Weaviate.Alias]?

        public init(aliases: [Weaviate.Alias]? = nil) {
            self.aliases = aliases
        }
    }
}
