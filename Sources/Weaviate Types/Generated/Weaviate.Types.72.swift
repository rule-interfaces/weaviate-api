public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deprecation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var status: String?
        @Named("apiType")
        public var apiType: String?
        public var msg: String?
        public var mitigation: String?
        @Named("sinceVersion")
        public var sinceVersion: String?
        @Named("plannedRemovalVersion")
        public var plannedRemovalVersion: String?
        @Named("removedIn")
        public var removedIn: String?
        @Named("removedTime")
        public var removedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("sinceTime")
        public var sinceTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var locations: [String]?

        public init(
            id: String? = nil,
            status: String? = nil,
            apiType: String? = nil,
            msg: String? = nil,
            mitigation: String? = nil,
            sinceVersion: String? = nil,
            plannedRemovalVersion: String? = nil,
            removedIn: String? = nil,
            removedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sinceTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            locations: [String]? = nil
        ) {
            self.id = id
            self.status = status
            self.apiType = apiType
            self.msg = msg
            self.mitigation = mitigation
            self.sinceVersion = sinceVersion
            self.plannedRemovalVersion = plannedRemovalVersion
            self.removedIn = removedIn
            self.removedTime = removedTime
            self.sinceTime = sinceTime
            self.locations = locations
        }
    }
}
