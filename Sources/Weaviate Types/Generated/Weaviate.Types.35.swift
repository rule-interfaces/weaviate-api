public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexStatusResponse: Hashable, Sendable, JSON.Coded {
        public var collection: String?
        public var properties: [Weaviate.PropertyIndexStatus]?

        public init(collection: String? = nil, properties: [Weaviate.PropertyIndexStatus]? = nil) {
            self.collection = collection
            self.properties = properties
        }
    }
}
