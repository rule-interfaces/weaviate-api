public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportCreateResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var backend: String?
        public var path: String?
        public var status: String?
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var classes: [String]?

        public init(id: String? = nil, backend: String? = nil, path: String? = nil, status: String? = nil, startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, classes: [String]? = nil) {
            self.id = id
            self.backend = backend
            self.path = path
            self.status = status
            self.startedAt = startedAt
            self.classes = classes
        }
    }
}
