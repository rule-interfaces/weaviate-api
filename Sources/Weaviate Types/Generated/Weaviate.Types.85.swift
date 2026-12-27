import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationReplicateDetailsReplicaStatusError: Hashable, Sendable, JSON.Coded {
        @Named("whenErroredUnixMs")
        public var whenErroredUnixMs: Int64?
        public var message: String?

        public init(whenErroredUnixMs: Int64? = nil, message: String? = nil) {
            self.whenErroredUnixMs = whenErroredUnixMs
            self.message = message
        }
    }
}
