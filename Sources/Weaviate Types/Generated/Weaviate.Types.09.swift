public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserOwnInfo: Hashable, Sendable, JSON.Coded {
        public var username: String
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var groups: [String]?
        public var roles: [Weaviate.Role]?

        public init(username: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, groups: [String]? = nil, roles: [Weaviate.Role]? = nil) {
            self.username = username
            self.expiresAt = expiresAt
            self.groups = groups
            self.roles = roles
        }
    }
}
