public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationScaleApplyResponse: Hashable, Sendable, JSON.Coded {
        @Named("operationIds")
        public var operationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        @Named("planId")
        public var planId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var collection: String

        public init(operationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], planId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, collection: String) {
            self.operationIds = operationIds
            self.planId = planId
            self.collection = collection
        }
    }
}
