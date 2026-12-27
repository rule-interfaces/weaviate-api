import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokenize: Tokenize.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WeaviateContracts.API.Tokenize.Request.Create) async throws(Weaviate.Failure) -> Weaviate.TokenizeResponse
        }
    }
}

extension WeaviateContracts.API.Tokenize: HTTP.Interface {}

extension WeaviateContracts.API.Tokenize.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/tokenize"
        HTTP.Body.json(WeaviateContracts.API.Tokenize.Request.Create.self)
    }
}

extension WeaviateContracts.API.Tokenize {
    public enum Request {}
}

extension WeaviateContracts.API.Tokenize.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var tokenization: WeaviateContracts.API.Tokenize.Request.Create.Tokenization
        @Named("analyzerConfig")
        public var analyzerConfig: Weaviate.TextAnalyzerConfig?
        public var stopwords: Weaviate.StopwordConfig?
        @Named("stopwordPresets")
        public var stopwordPresets: [String: [String]]?

        public init(
            text: String,
            tokenization: WeaviateContracts.API.Tokenize.Request.Create.Tokenization,
            analyzerConfig: Weaviate.TextAnalyzerConfig? = nil,
            stopwords: Weaviate.StopwordConfig? = nil,
            stopwordPresets: [String: [String]]? = nil
        ) {
            self.text = text
            self.tokenization = tokenization
            self.analyzerConfig = analyzerConfig
            self.stopwords = stopwords
            self.stopwordPresets = stopwordPresets
        }
    }
}

extension WeaviateContracts.API.Tokenize.Request.Create.Tokenization {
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

extension WeaviateContracts.API.Tokenize.Request.Create {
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
