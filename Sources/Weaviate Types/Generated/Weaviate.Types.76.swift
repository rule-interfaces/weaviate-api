public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaLicense: Hashable, Sendable, JSON.Coded {
        public var edition: String?
        @Named("documentationHref")
        public var documentationHref: String?
        public var status: String?
        @Named("licenseId")
        public var licenseId: String?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastCheckedAt")
        public var lastCheckedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("gracePeriodEndsAt")
        public var gracePeriodEndsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enforcing: Bool?
        @Named("clusterMismatch")
        public var clusterMismatch: Bool?

        public init(
            edition: String? = nil,
            documentationHref: String? = nil,
            status: String? = nil,
            licenseId: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastCheckedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gracePeriodEndsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enforcing: Bool? = nil,
            clusterMismatch: Bool? = nil
        ) {
            self.edition = edition
            self.documentationHref = documentationHref
            self.status = status
            self.licenseId = licenseId
            self.expiresAt = expiresAt
            self.lastCheckedAt = lastCheckedAt
            self.gracePeriodEndsAt = gracePeriodEndsAt
            self.enforcing = enforcing
            self.clusterMismatch = clusterMismatch
        }
    }
}
