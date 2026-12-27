public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenizerUserDictConfig: Hashable, Sendable, JSON.Coded {
        public var tokenizer: String?
        public var replacements: [Weaviate.TokenizerUserDictConfig.Replacements]?

        public init(tokenizer: String? = nil, replacements: [Weaviate.TokenizerUserDictConfig.Replacements]? = nil) {
            self.tokenizer = tokenizer
            self.replacements = replacements
        }
    }
}

extension Weaviate.TokenizerUserDictConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replacements: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var target: String

        public init(source: String, target: String) {
            self.source = source
            self.target = target
        }
    }
}
