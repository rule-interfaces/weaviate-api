import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardStatusGetResponse: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var status: String?
        public var perNodeStatus: [String: String]?
        @Named("vectorQueueSize")
        public var vectorQueueSize: Int64?

        public init(name: String? = nil, status: String? = nil, perNodeStatus: [String: String]? = nil, vectorQueueSize: Int64? = nil) {
            self.name = name
            self.status = status
            self.perNodeStatus = perNodeStatus
            self.vectorQueueSize = vectorQueueSize
        }
    }
}
