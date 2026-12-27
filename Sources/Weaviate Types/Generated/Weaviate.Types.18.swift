public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleRef: Hashable, Sendable, JSON.Coded {
        public var `class`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var schema: JSON?
        public var beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var classification: Weaviate.ReferenceMetaClassification?

        public init(
            class: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            schema: JSON? = nil,
            beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            classification: Weaviate.ReferenceMetaClassification? = nil
        ) {
            self.`class` = `class`
            self.schema = schema
            self.beacon = beacon
            self.href = href
            self.classification = classification
        }
    }
}
