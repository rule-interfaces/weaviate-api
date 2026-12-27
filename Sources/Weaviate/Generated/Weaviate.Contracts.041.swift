import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Schema {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            var index: WeaviateContracts.API.Schema.Properties.Index { get }
            func create(className: String, _ request: WeaviateContracts.API.Schema.Properties.Request.Create) async throws(Weaviate.Failure) -> Weaviate.Property
            func tokenize(className: String, propertyName: String, _ request: WeaviateContracts.API.Schema.Properties.Request.Tokenize) async throws(Weaviate.Failure) -> Weaviate.TokenizeResponse
        }
    }
}

extension WeaviateContracts.API.Schema.Properties: HTTP.Interface {}

extension WeaviateContracts.API.Schema.Properties.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/schema"
        \.className
        "properties"
        HTTP.Body.json(WeaviateContracts.API.Schema.Properties.Request.Create.self)
    }
}

extension WeaviateContracts.API.Schema.Properties.Tokenize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/schema"
        \.className
        "properties"
        \.propertyName
        "tokenize"
        HTTP.Body.json(WeaviateContracts.API.Schema.Properties.Request.Tokenize.self)
    }
}

extension WeaviateContracts.API.Schema.Properties {
    public enum Request {}
}

extension WeaviateContracts.API.Schema.Properties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("dataType")
        public var dataType: [String]?
        public var description: String?
        @Named("moduleConfig")
        public var moduleConfig: JSON?
        public var name: String?
        @Named("indexInverted")
        public var indexInverted: Bool?
        @Named("bucketGeneration")
        public var bucketGeneration: Int64?
        @Named("searchableBlockmax")
        public var searchableBlockmax: Bool?
        @Named("indexFilterable")
        public var indexFilterable: Bool?
        @Named("indexSearchable")
        public var indexSearchable: Bool?
        @Named("indexRangeFilters")
        public var indexRangeFilters: Bool?
        public var tokenization: WeaviateContracts.API.Schema.Properties.Request.Create.Tokenization?
        @Named("nestedProperties")
        public var nestedProperties: [Weaviate.NestedProperty]?
        @Named("disableDuplicatedReferences")
        public var disableDuplicatedReferences: Bool?
        @Named("textAnalyzer")
        public var textAnalyzer: Weaviate.TextAnalyzerConfig?

        public init(
            dataType: [String]? = nil,
            description: String? = nil,
            moduleConfig: JSON? = nil,
            name: String? = nil,
            indexInverted: Bool? = nil,
            bucketGeneration: Int64? = nil,
            searchableBlockmax: Bool? = nil,
            indexFilterable: Bool? = nil,
            indexSearchable: Bool? = nil,
            indexRangeFilters: Bool? = nil,
            tokenization: WeaviateContracts.API.Schema.Properties.Request.Create.Tokenization? = nil,
            nestedProperties: [Weaviate.NestedProperty]? = nil,
            disableDuplicatedReferences: Bool? = nil,
            textAnalyzer: Weaviate.TextAnalyzerConfig? = nil
        ) {
            self.dataType = dataType
            self.description = description
            self.moduleConfig = moduleConfig
            self.name = name
            self.indexInverted = indexInverted
            self.bucketGeneration = bucketGeneration
            self.searchableBlockmax = searchableBlockmax
            self.indexFilterable = indexFilterable
            self.indexSearchable = indexSearchable
            self.indexRangeFilters = indexRangeFilters
            self.tokenization = tokenization
            self.nestedProperties = nestedProperties
            self.disableDuplicatedReferences = disableDuplicatedReferences
            self.textAnalyzer = textAnalyzer
        }
    }
}

extension WeaviateContracts.API.Schema.Properties.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tokenize: Hashable, Sendable, JSON.Coded {
        public var text: String

        public init(text: String) {
            self.text = text
        }
    }
}

extension WeaviateContracts.API.Schema.Properties.Request.Create.Tokenization {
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

extension WeaviateContracts.API.Schema.Properties.Request.Create {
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
