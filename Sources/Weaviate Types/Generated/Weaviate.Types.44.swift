import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectTtlConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("defaultTtl")
        public var defaultTtl: Int64?
        @Named("deleteOn")
        public var deleteOn: String?
        @Named("filterExpiredObjects")
        public var filterExpiredObjects: Bool?

        public init(enabled: Bool? = nil, defaultTtl: Int64? = nil, deleteOn: String? = nil, filterExpiredObjects: Bool? = nil) {
            self.enabled = enabled
            self.defaultTtl = defaultTtl
            self.deleteOn = deleteOn
            self.filterExpiredObjects = filterExpiredObjects
        }
    }
}
