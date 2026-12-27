public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var `class`: String?
        @Named("vectorWeights")
        public var vectorWeights: JSON?
        public var properties: JSON?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("creationTimeUnix")
        public var creationTimeUnix: Int64?
        @Named("lastUpdateTimeUnix")
        public var lastUpdateTimeUnix: Int64?
        public var vector: [Double]?
        public var vectors: [String: JSON]?
        public var tenant: String?
        public var additional: [String: JSON]?

        public init(
            class: String? = nil,
            vectorWeights: JSON? = nil,
            properties: JSON? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            creationTimeUnix: Int64? = nil,
            lastUpdateTimeUnix: Int64? = nil,
            vector: [Double]? = nil,
            vectors: [String: JSON]? = nil,
            tenant: String? = nil,
            additional: [String: JSON]? = nil
        ) {
            self.`class` = `class`
            self.vectorWeights = vectorWeights
            self.properties = properties
            self.id = id
            self.creationTimeUnix = creationTimeUnix
            self.lastUpdateTimeUnix = lastUpdateTimeUnix
            self.vector = vector
            self.vectors = vectors
            self.tenant = tenant
            self.additional = additional
        }
    }
}
