public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var match: Weaviate.BatchDeleteResponse.Match?
        public var output: String?
        @Named("deletionTimeUnixMilli")
        public var deletionTimeUnixMilli: Int64?
        @Named("dryRun")
        public var dryRun: Bool?
        public var results: Weaviate.BatchDeleteResponse.Results?

        public init(
            match: Weaviate.BatchDeleteResponse.Match? = nil,
            output: String? = nil,
            deletionTimeUnixMilli: Int64? = nil,
            dryRun: Bool? = nil,
            results: Weaviate.BatchDeleteResponse.Results? = nil
        ) {
            self.match = match
            self.output = output
            self.deletionTimeUnixMilli = deletionTimeUnixMilli
            self.dryRun = dryRun
            self.results = results
        }
    }
}

extension Weaviate.BatchDeleteResponse.Results.Objects.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "DRYRUN": .dryrun
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .dryrun: "DRYRUN"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Weaviate.BatchDeleteResponse.Results.Objects {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case dryrun
        case failed
        case other(String)
    }
}

extension Weaviate.BatchDeleteResponse.Results {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Objects: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var status: Weaviate.BatchDeleteResponse.Results.Objects.Status?
        public var errors: Weaviate.ErrorResponse?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, status: Weaviate.BatchDeleteResponse.Results.Objects.Status? = nil, errors: Weaviate.ErrorResponse? = nil) {
            self.id = id
            self.status = status
            self.errors = errors
        }
    }
}

extension Weaviate.BatchDeleteResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var `class`: String?
        public var `where`: Weaviate.WhereFilter?

        public init(class: String? = nil, where: Weaviate.WhereFilter? = nil) {
            self.`class` = `class`
            self.`where` = `where`
        }
    }
}

extension Weaviate.BatchDeleteResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var matches: Double?
        public var limit: Double?
        public var successful: Double?
        public var failed: Double?
        public var objects: [Weaviate.BatchDeleteResponse.Results.Objects]?

        public init(matches: Double? = nil, limit: Double? = nil, successful: Double? = nil, failed: Double? = nil, objects: [Weaviate.BatchDeleteResponse.Results.Objects]? = nil) {
            self.matches = matches
            self.limit = limit
            self.successful = successful
            self.failed = failed
            self.objects = objects
        }
    }
}
