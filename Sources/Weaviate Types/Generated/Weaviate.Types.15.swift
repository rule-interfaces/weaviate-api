public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Role: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var permissions: [Weaviate.Permission]

        public init(name: String, permissions: [Weaviate.Permission]) {
            self.name = name
            self.permissions = permissions
        }
    }
}
