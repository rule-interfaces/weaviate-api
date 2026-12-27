import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchReferenceSelector: Hashable, Sendable, JSON.Coded {
        @Named("linkOn")
        public var linkOn: String
        @Named("targetCollection")
        public var targetCollection: String?
        @Named("returnProperties")
        public var returnProperties: [String]?
        @Named("returnMetadata")
        public var returnMetadata: [Weaviate.SearchReferenceSelector.ReturnMetadata]?
        @Named("returnReferences")
        public var returnReferences: [Weaviate.SearchReferenceSelector]?

        public init(
            linkOn: String,
            targetCollection: String? = nil,
            returnProperties: [String]? = nil,
            returnMetadata: [Weaviate.SearchReferenceSelector.ReturnMetadata]? = nil,
            returnReferences: [Weaviate.SearchReferenceSelector]? = nil
        ) {
            self.linkOn = linkOn
            self.targetCollection = targetCollection
            self.returnProperties = returnProperties
            self.returnMetadata = returnMetadata
            self.returnReferences = returnReferences
        }
    }
}

extension Weaviate.SearchReferenceSelector.ReturnMetadata {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "id": .id
            case "creationTime": .creationTime
            case "lastUpdateTime": .lastUpdateTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .id: "id"
        case .creationTime: "creationTime"
        case .lastUpdateTime: "lastUpdateTime"
        case .other(let value): value
        }
    }
}

extension Weaviate.SearchReferenceSelector {
    public enum ReturnMetadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case id
        case creationTime
        case lastUpdateTime
        case other(String)
    }
}
