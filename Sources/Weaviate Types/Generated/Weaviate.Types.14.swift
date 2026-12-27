public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserImportResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Weaviate.UserImportResult]

        public init(results: [Weaviate.UserImportResult]) {
            self.results = results
        }
    }
}
