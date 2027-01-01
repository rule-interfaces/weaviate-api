import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchVectorIndexParams: Hashable, Sendable, JSON.Coded {
        public var ef: Int64?
        @Named("searchProbe")
        public var searchProbe: Int64?
        @Named("filterStrategy")
        public var filterStrategy: Weaviate.SearchVectorIndexParams.FilterStrategy?

        public init(ef: Int64? = nil, searchProbe: Int64? = nil, filterStrategy: Weaviate.SearchVectorIndexParams.FilterStrategy? = nil) {
            self.ef = ef
            self.searchProbe = searchProbe
            self.filterStrategy = filterStrategy
        }
    }
}

extension Weaviate.SearchVectorIndexParams.FilterStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sweeping": .sweeping
            case "acorn": .acorn
            case "pathseer": .pathseer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sweeping: "sweeping"
        case .acorn: "acorn"
        case .pathseer: "pathseer"
        case .other(let value): value
        }
    }
}

extension Weaviate.SearchVectorIndexParams {
    public enum FilterStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sweeping
        case acorn
        case pathseer
        case other(String)
    }
}
