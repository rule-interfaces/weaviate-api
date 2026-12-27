public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationReplicateForceDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var deleted: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        @Named("dryRun")
        public var dryRun: Bool?

        public init(deleted: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil, dryRun: Bool? = nil) {
            self.deleted = deleted
            self.dryRun = dryRun
        }
    }
}
