import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextAnalyzerConfig: Hashable, Sendable, JSON.Coded {
        @Named("asciiFold")
        public var asciiFold: Bool?
        @Named("asciiFoldIgnore")
        public var asciiFoldIgnore: [String]?
        @Named("stopwordPreset")
        public var stopwordPreset: String?

        public init(asciiFold: Bool? = nil, asciiFoldIgnore: [String]? = nil, stopwordPreset: String? = nil) {
            self.asciiFold = asciiFold
            self.asciiFoldIgnore = asciiFoldIgnore
            self.stopwordPreset = stopwordPreset
        }
    }
}
