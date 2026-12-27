public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchReference: Hashable, Sendable, JSON.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var to: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tenant: String?

        public init(from: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, to: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, tenant: String? = nil) {
            self.from = from
            self.to = to
            self.tenant = tenant
        }
    }
}
