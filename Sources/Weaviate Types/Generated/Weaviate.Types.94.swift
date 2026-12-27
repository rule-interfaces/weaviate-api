public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultReference: Hashable, Sendable, JSON.Coded {
        public var properties: [String: JSON]
        public var collection: String?
        public var references: [String: [Weaviate.SearchResultReference]]?
        public var metadata: Weaviate.SearchResultReferenceMetadata?

        public init(properties: [String: JSON], collection: String? = nil, references: [String: [Weaviate.SearchResultReference]]? = nil, metadata: Weaviate.SearchResultReferenceMetadata? = nil) {
            self.properties = properties
            self.collection = collection
            self.references = references
            self.metadata = metadata
        }
    }
}
