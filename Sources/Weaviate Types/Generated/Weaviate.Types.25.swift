public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchReferenceResponse: Hashable, Sendable, JSON.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var to: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tenant: String?
        public var result: Weaviate.BatchReferenceResponse.Result?

        public init(
            from: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            to: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tenant: String? = nil,
            result: Weaviate.BatchReferenceResponse.Result? = nil
        ) {
            self.from = from
            self.to = to
            self.tenant = tenant
            self.result = result
        }
    }
}

extension Weaviate.BatchReferenceResponse.Result.Status {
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

extension Weaviate.BatchReferenceResponse.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failed
        case other(String)
    }
}

extension Weaviate.BatchReferenceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var status: Weaviate.BatchReferenceResponse.Result.Status?
        public var errors: Weaviate.ErrorResponse?

        public init(status: Weaviate.BatchReferenceResponse.Result.Status? = nil, errors: Weaviate.ErrorResponse? = nil) {
            self.status = status
            self.errors = errors
        }
    }
}
