public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultObject: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var properties: [String: JSON]
        public var references: [String: [Weaviate.SearchResultReference]]?
        public var metadata: Weaviate.SearchResultMetadata?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            properties: [String: JSON],
            references: [String: [Weaviate.SearchResultReference]]? = nil,
            metadata: Weaviate.SearchResultMetadata? = nil
        ) {
            self.id = id
            self.properties = properties
            self.references = references
            self.metadata = metadata
        }
    }
}
