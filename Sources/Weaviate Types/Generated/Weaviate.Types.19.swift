import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectsListResponse: Hashable, Sendable, JSON.Coded {
        public var objects: [Weaviate.Object]?
        public var deprecations: [Weaviate.Deprecation]?
        @Named("totalResults")
        public var totalResults: Int64?

        public init(objects: [Weaviate.Object]? = nil, deprecations: [Weaviate.Deprecation]? = nil, totalResults: Int64? = nil) {
            self.objects = objects
            self.deprecations = deprecations
            self.totalResults = totalResults
        }
    }
}
