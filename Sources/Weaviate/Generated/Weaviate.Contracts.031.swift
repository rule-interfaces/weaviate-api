public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WeaviateContracts.API.Objects.Validate.Request.Create) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Objects.Validate: HTTP.Interface {}

extension WeaviateContracts.API.Objects.Validate.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/objects/validate"
        HTTP.Body.json(WeaviateContracts.API.Objects.Validate.Request.Create.self)
    }
}

extension WeaviateContracts.API.Objects.Validate {
    public enum Request {}
}

extension WeaviateContracts.API.Objects.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
