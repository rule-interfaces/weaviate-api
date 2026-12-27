import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NestedProperty: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public var dataType: [String]?
        public var description: String?
        public var name: String?
        @Named("indexFilterable")
        public var indexFilterable: Bool?
        @Named("indexSearchable")
        public var indexSearchable: Bool?
        @Named("indexRangeFilters")
        public var indexRangeFilters: Bool?
        public var tokenization: Weaviate.NestedProperty.Tokenization?
        @Named("nestedProperties")
        public var nestedProperties: [Weaviate.NestedProperty]?
        @Named("textAnalyzer")
        public var textAnalyzer: Weaviate.TextAnalyzerConfig?

        public init(
            dataType: [String]? = nil,
            description: String? = nil,
            name: String? = nil,
            indexFilterable: Bool? = nil,
            indexSearchable: Bool? = nil,
            indexRangeFilters: Bool? = nil,
            tokenization: Weaviate.NestedProperty.Tokenization? = nil,
            nestedProperties: [Weaviate.NestedProperty]? = nil,
            textAnalyzer: Weaviate.TextAnalyzerConfig? = nil
        ) {
            self.dataType = dataType
            self.description = description
            self.name = name
            self.indexFilterable = indexFilterable
            self.indexSearchable = indexSearchable
            self.indexRangeFilters = indexRangeFilters
            self.tokenization = tokenization
            self.nestedProperties = nestedProperties
            self.textAnalyzer = textAnalyzer
        }
    }
}

extension Weaviate.NestedProperty.Tokenization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "word": .word
            case "lowercase": .lowercase
            case "whitespace": .whitespace
            case "field": .field
            case "trigram": .trigram
            case "gse": .gse
            case "kagome_kr": .kagomeKr
            case "kagome_ja": .kagomeJa
            case "gse_ch": .gseCh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .word: "word"
        case .lowercase: "lowercase"
        case .whitespace: "whitespace"
        case .field: "field"
        case .trigram: "trigram"
        case .gse: "gse"
        case .kagomeKr: "kagome_kr"
        case .kagomeJa: "kagome_ja"
        case .gseCh: "gse_ch"
        case .other(let value): value
        }
    }
}

extension Weaviate.NestedProperty {
    public enum Tokenization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case word
        case lowercase
        case whitespace
        case field
        case trigram
        case gse
        case kagomeKr
        case kagomeJa
        case gseCh
        case other(String)
    }
}
