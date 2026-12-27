public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schema: Hashable, Sendable, JSON.Coded {
        public var classes: [Weaviate.Class]?
        public var maintainer: Coder::Coder.Text<Email::Email.Address>?
        public var name: String?

        public init(classes: [Weaviate.Class]? = nil, maintainer: Coder::Coder.Text<Email::Email.Address>? = nil, name: String? = nil) {
            self.classes = classes
            self.maintainer = maintainer
            self.name = name
        }
    }
}
