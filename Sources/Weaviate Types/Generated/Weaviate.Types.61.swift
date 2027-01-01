public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Classification: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var `class`: String?
        @Named("classifyProperties")
        public var classifyProperties: [String]?
        @Named("basedOnProperties")
        public var basedOnProperties: [String]?
        public var status: Weaviate.Classification.Status?
        public var meta: Weaviate.ClassificationMeta?
        public var type: String?
        public var settings: JSON?
        public var error: String?
        public var filters: Weaviate.Classification.Filters?

        @inline(never)
        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            class: String? = nil,
            classifyProperties: [String]? = nil,
            basedOnProperties: [String]? = nil,
            status: Weaviate.Classification.Status? = nil,
            meta: Weaviate.ClassificationMeta? = nil,
            type: String? = nil,
            settings: JSON? = nil,
            error: String? = nil,
            filters: Weaviate.Classification.Filters? = nil
        ) {
            self.id = id
            self.`class` = `class`
            self.classifyProperties = classifyProperties
            self.basedOnProperties = basedOnProperties
            self.status = status
            self.meta = meta
            self.type = type
            self.settings = settings
            self.error = error
            self.filters = filters
        }
    }
}

extension Weaviate.Classification.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Weaviate.Classification {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case completed
        case failed
        case other(String)
    }
}

extension Weaviate.Classification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        @Named("sourceWhere")
        public var sourceWhere: Weaviate.WhereFilter?
        @Named("trainingSetWhere")
        public var trainingSetWhere: Weaviate.WhereFilter?
        @Named("targetWhere")
        public var targetWhere: Weaviate.WhereFilter?

        @inline(never)
        public init(sourceWhere: Weaviate.WhereFilter? = nil, trainingSetWhere: Weaviate.WhereFilter? = nil, targetWhere: Weaviate.WhereFilter? = nil) {
            self.sourceWhere = sourceWhere
            self.trainingSetWhere = trainingSetWhere
            self.targetWhere = targetWhere
        }
    }
}
