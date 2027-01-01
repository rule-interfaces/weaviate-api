public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultReferenceMetadata: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("creationTime")
        public var creationTime: Int64?
        @Named("lastUpdateTime")
        public var lastUpdateTime: Int64?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, creationTime: Int64? = nil, lastUpdateTime: Int64? = nil) {
            self.id = id
            self.creationTime = creationTime
            self.lastUpdateTime = lastUpdateTime
        }
    }
}
