public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectsGetResponse: Hashable, Sendable, JSON.Coded {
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
        public var deprecations: [Weaviate.Deprecation]?
        public var result: Weaviate.ObjectsGetResponse.Result?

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
            additional: [String: JSON]? = nil,
            deprecations: [Weaviate.Deprecation]? = nil,
            result: Weaviate.ObjectsGetResponse.Result? = nil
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
            self.deprecations = deprecations
            self.result = result
        }
    }
}

extension Weaviate.ObjectsGetResponse.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Weaviate.ObjectsGetResponse.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failed
        case other(String)
    }
}

extension Weaviate.ObjectsGetResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var status: Weaviate.ObjectsGetResponse.Result.Status?
        public var errors: Weaviate.ErrorResponse?

        public init(status: Weaviate.ObjectsGetResponse.Result.Status? = nil, errors: Weaviate.ErrorResponse? = nil) {
            self.status = status
            self.errors = errors
        }
    }
}
