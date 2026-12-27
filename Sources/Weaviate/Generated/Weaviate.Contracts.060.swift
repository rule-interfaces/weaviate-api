public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func bm25(collection: String, _ request: WeaviateContracts.API.Search.Request.Bm25) async throws(Weaviate.Failure) -> Weaviate.SearchResponse
            func hybrid(collection: String, _ request: WeaviateContracts.API.Search.Request.Hybrid) async throws(Weaviate.Failure) -> Weaviate.SearchResponse
            func nearObject(collection: String, _ request: WeaviateContracts.API.Search.Request.NearObject) async throws(Weaviate.Failure) -> Weaviate.SearchResponse
            func nearText(collection: String, _ request: WeaviateContracts.API.Search.Request.NearText) async throws(Weaviate.Failure) -> Weaviate.SearchResponse
            func nearVector(collection: String, _ request: WeaviateContracts.API.Search.Request.NearVector) async throws(Weaviate.Failure) -> Weaviate.SearchResponse
        }
    }
}

extension WeaviateContracts.API.Search: HTTP.Interface {}

extension WeaviateContracts.API.Search.Bm25: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/search"
        \.collection
        "bm25"
        HTTP.Body.json(WeaviateContracts.API.Search.Request.Bm25.self)
    }
}

extension WeaviateContracts.API.Search.Hybrid: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/search"
        \.collection
        "hybrid"
        HTTP.Body.json(WeaviateContracts.API.Search.Request.Hybrid.self)
    }
}

extension WeaviateContracts.API.Search.NearObject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/search"
        \.collection
        "near-object"
        HTTP.Body.json(WeaviateContracts.API.Search.Request.NearObject.self)
    }
}

extension WeaviateContracts.API.Search.NearText: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/search"
        \.collection
        "near-text"
        HTTP.Body.json(WeaviateContracts.API.Search.Request.NearText.self)
    }
}

extension WeaviateContracts.API.Search.NearVector: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/search"
        \.collection
        "near-vector"
        HTTP.Body.json(WeaviateContracts.API.Search.Request.NearVector.self)
    }
}

extension WeaviateContracts.API.Search {
    public enum Request {}
}

extension WeaviateContracts.API.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bm25: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var `where`: Weaviate.WhereFilter?
        public var limit: Int64?
        public var offset: Int64?
        @Named("autoLimit")
        public var autoLimit: Int64?
        @Named("returnProperties")
        public var returnProperties: [String]?
        @Named("returnReferences")
        public var returnReferences: [Weaviate.SearchReferenceSelector]?
        @Named("returnMetadata")
        public var returnMetadata: [WeaviateContracts.API.Search.Request.Bm25.ReturnMetadata]?
        public var tenant: String?
        @Named("consistencyLevel")
        public var consistencyLevel: WeaviateContracts.API.Search.Request.Bm25.ConsistencyLevel?
        @Named("singlePrompt")
        public var singlePrompt: String?
        @Named("groupedTask")
        public var groupedTask: String?
        @Named("groupBy")
        public var groupBy: String?
        @Named("numberOfGroups")
        public var numberOfGroups: Int64?
        @Named("objectsPerGroup")
        public var objectsPerGroup: Int64?
        public var rerank: Weaviate.SearchRerank?
        @Named("queryProperties")
        public var queryProperties: [String]?

        public init(
            query: String,
            where: Weaviate.WhereFilter? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            autoLimit: Int64? = nil,
            returnProperties: [String]? = nil,
            returnReferences: [Weaviate.SearchReferenceSelector]? = nil,
            returnMetadata: [WeaviateContracts.API.Search.Request.Bm25.ReturnMetadata]? = nil,
            tenant: String? = nil,
            consistencyLevel: WeaviateContracts.API.Search.Request.Bm25.ConsistencyLevel? = nil,
            singlePrompt: String? = nil,
            groupedTask: String? = nil,
            groupBy: String? = nil,
            numberOfGroups: Int64? = nil,
            objectsPerGroup: Int64? = nil,
            rerank: Weaviate.SearchRerank? = nil,
            queryProperties: [String]? = nil
        ) {
            self.query = query
            self.`where` = `where`
            self.limit = limit
            self.offset = offset
            self.autoLimit = autoLimit
            self.returnProperties = returnProperties
            self.returnReferences = returnReferences
            self.returnMetadata = returnMetadata
            self.tenant = tenant
            self.consistencyLevel = consistencyLevel
            self.singlePrompt = singlePrompt
            self.groupedTask = groupedTask
            self.groupBy = groupBy
            self.numberOfGroups = numberOfGroups
            self.objectsPerGroup = objectsPerGroup
            self.rerank = rerank
            self.queryProperties = queryProperties
        }
    }
}

extension WeaviateContracts.API.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hybrid: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var `where`: Weaviate.WhereFilter?
        public var limit: Int64?
        public var offset: Int64?
        @Named("autoLimit")
        public var autoLimit: Int64?
        @Named("returnProperties")
        public var returnProperties: [String]?
        @Named("returnReferences")
        public var returnReferences: [Weaviate.SearchReferenceSelector]?
        @Named("returnMetadata")
        public var returnMetadata: [WeaviateContracts.API.Search.Request.Hybrid.ReturnMetadata]?
        public var tenant: String?
        @Named("consistencyLevel")
        public var consistencyLevel: WeaviateContracts.API.Search.Request.Hybrid.ConsistencyLevel?
        @Named("singlePrompt")
        public var singlePrompt: String?
        @Named("groupedTask")
        public var groupedTask: String?
        @Named("groupBy")
        public var groupBy: String?
        @Named("numberOfGroups")
        public var numberOfGroups: Int64?
        @Named("objectsPerGroup")
        public var objectsPerGroup: Int64?
        public var rerank: Weaviate.SearchRerank?
        public var alpha: Double?
        @Named("fusionType")
        public var fusionType: WeaviateContracts.API.Search.Request.Hybrid.FusionType?
        @Named("maxVectorDistance")
        public var maxVectorDistance: Double?
        @Named("queryProperties")
        public var queryProperties: [String]?
        @Named("targetVector")
        public var targetVector: String?
        public var vector: JSON?

        public init(
            query: String,
            where: Weaviate.WhereFilter? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            autoLimit: Int64? = nil,
            returnProperties: [String]? = nil,
            returnReferences: [Weaviate.SearchReferenceSelector]? = nil,
            returnMetadata: [WeaviateContracts.API.Search.Request.Hybrid.ReturnMetadata]? = nil,
            tenant: String? = nil,
            consistencyLevel: WeaviateContracts.API.Search.Request.Hybrid.ConsistencyLevel? = nil,
            singlePrompt: String? = nil,
            groupedTask: String? = nil,
            groupBy: String? = nil,
            numberOfGroups: Int64? = nil,
            objectsPerGroup: Int64? = nil,
            rerank: Weaviate.SearchRerank? = nil,
            alpha: Double? = nil,
            fusionType: WeaviateContracts.API.Search.Request.Hybrid.FusionType? = nil,
            maxVectorDistance: Double? = nil,
            queryProperties: [String]? = nil,
            targetVector: String? = nil,
            vector: JSON? = nil
        ) {
            self.query = query
            self.`where` = `where`
            self.limit = limit
            self.offset = offset
            self.autoLimit = autoLimit
            self.returnProperties = returnProperties
            self.returnReferences = returnReferences
            self.returnMetadata = returnMetadata
            self.tenant = tenant
            self.consistencyLevel = consistencyLevel
            self.singlePrompt = singlePrompt
            self.groupedTask = groupedTask
            self.groupBy = groupBy
            self.numberOfGroups = numberOfGroups
            self.objectsPerGroup = objectsPerGroup
            self.rerank = rerank
            self.alpha = alpha
            self.fusionType = fusionType
            self.maxVectorDistance = maxVectorDistance
            self.queryProperties = queryProperties
            self.targetVector = targetVector
            self.vector = vector
        }
    }
}

extension WeaviateContracts.API.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NearObject: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var `where`: Weaviate.WhereFilter?
        public var limit: Int64?
        public var offset: Int64?
        @Named("autoLimit")
        public var autoLimit: Int64?
        @Named("returnProperties")
        public var returnProperties: [String]?
        @Named("returnReferences")
        public var returnReferences: [Weaviate.SearchReferenceSelector]?
        @Named("returnMetadata")
        public var returnMetadata: [WeaviateContracts.API.Search.Request.NearObject.ReturnMetadata]?
        public var tenant: String?
        @Named("consistencyLevel")
        public var consistencyLevel: WeaviateContracts.API.Search.Request.NearObject.ConsistencyLevel?
        @Named("singlePrompt")
        public var singlePrompt: String?
        @Named("groupedTask")
        public var groupedTask: String?
        @Named("groupBy")
        public var groupBy: String?
        @Named("numberOfGroups")
        public var numberOfGroups: Int64?
        @Named("objectsPerGroup")
        public var objectsPerGroup: Int64?
        public var rerank: Weaviate.SearchRerank?
        public var certainty: Double?
        public var distance: Double?
        @Named("targetVector")
        public var targetVector: String?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            where: Weaviate.WhereFilter? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            autoLimit: Int64? = nil,
            returnProperties: [String]? = nil,
            returnReferences: [Weaviate.SearchReferenceSelector]? = nil,
            returnMetadata: [WeaviateContracts.API.Search.Request.NearObject.ReturnMetadata]? = nil,
            tenant: String? = nil,
            consistencyLevel: WeaviateContracts.API.Search.Request.NearObject.ConsistencyLevel? = nil,
            singlePrompt: String? = nil,
            groupedTask: String? = nil,
            groupBy: String? = nil,
            numberOfGroups: Int64? = nil,
            objectsPerGroup: Int64? = nil,
            rerank: Weaviate.SearchRerank? = nil,
            certainty: Double? = nil,
            distance: Double? = nil,
            targetVector: String? = nil
        ) {
            self.id = id
            self.`where` = `where`
            self.limit = limit
            self.offset = offset
            self.autoLimit = autoLimit
            self.returnProperties = returnProperties
            self.returnReferences = returnReferences
            self.returnMetadata = returnMetadata
            self.tenant = tenant
            self.consistencyLevel = consistencyLevel
            self.singlePrompt = singlePrompt
            self.groupedTask = groupedTask
            self.groupBy = groupBy
            self.numberOfGroups = numberOfGroups
            self.objectsPerGroup = objectsPerGroup
            self.rerank = rerank
            self.certainty = certainty
            self.distance = distance
            self.targetVector = targetVector
        }
    }
}

extension WeaviateContracts.API.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NearText: Hashable, Sendable, JSON.Coded {
        public var query: [String]
        public var `where`: Weaviate.WhereFilter?
        public var limit: Int64?
        public var offset: Int64?
        @Named("autoLimit")
        public var autoLimit: Int64?
        @Named("returnProperties")
        public var returnProperties: [String]?
        @Named("returnReferences")
        public var returnReferences: [Weaviate.SearchReferenceSelector]?
        @Named("returnMetadata")
        public var returnMetadata: [WeaviateContracts.API.Search.Request.NearText.ReturnMetadata]?
        public var tenant: String?
        @Named("consistencyLevel")
        public var consistencyLevel: WeaviateContracts.API.Search.Request.NearText.ConsistencyLevel?
        @Named("singlePrompt")
        public var singlePrompt: String?
        @Named("groupedTask")
        public var groupedTask: String?
        @Named("groupBy")
        public var groupBy: String?
        @Named("numberOfGroups")
        public var numberOfGroups: Int64?
        @Named("objectsPerGroup")
        public var objectsPerGroup: Int64?
        public var rerank: Weaviate.SearchRerank?
        public var certainty: Double?
        public var distance: Double?
        @Named("targetVector")
        public var targetVector: String?

        public init(
            query: [String],
            where: Weaviate.WhereFilter? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            autoLimit: Int64? = nil,
            returnProperties: [String]? = nil,
            returnReferences: [Weaviate.SearchReferenceSelector]? = nil,
            returnMetadata: [WeaviateContracts.API.Search.Request.NearText.ReturnMetadata]? = nil,
            tenant: String? = nil,
            consistencyLevel: WeaviateContracts.API.Search.Request.NearText.ConsistencyLevel? = nil,
            singlePrompt: String? = nil,
            groupedTask: String? = nil,
            groupBy: String? = nil,
            numberOfGroups: Int64? = nil,
            objectsPerGroup: Int64? = nil,
            rerank: Weaviate.SearchRerank? = nil,
            certainty: Double? = nil,
            distance: Double? = nil,
            targetVector: String? = nil
        ) {
            self.query = query
            self.`where` = `where`
            self.limit = limit
            self.offset = offset
            self.autoLimit = autoLimit
            self.returnProperties = returnProperties
            self.returnReferences = returnReferences
            self.returnMetadata = returnMetadata
            self.tenant = tenant
            self.consistencyLevel = consistencyLevel
            self.singlePrompt = singlePrompt
            self.groupedTask = groupedTask
            self.groupBy = groupBy
            self.numberOfGroups = numberOfGroups
            self.objectsPerGroup = objectsPerGroup
            self.rerank = rerank
            self.certainty = certainty
            self.distance = distance
            self.targetVector = targetVector
        }
    }
}

extension WeaviateContracts.API.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NearVector: Hashable, Sendable, JSON.Coded {
        public var vector: JSON
        public var `where`: Weaviate.WhereFilter?
        public var limit: Int64?
        public var offset: Int64?
        @Named("autoLimit")
        public var autoLimit: Int64?
        @Named("returnProperties")
        public var returnProperties: [String]?
        @Named("returnReferences")
        public var returnReferences: [Weaviate.SearchReferenceSelector]?
        @Named("returnMetadata")
        public var returnMetadata: [WeaviateContracts.API.Search.Request.NearVector.ReturnMetadata]?
        public var tenant: String?
        @Named("consistencyLevel")
        public var consistencyLevel: WeaviateContracts.API.Search.Request.NearVector.ConsistencyLevel?
        @Named("singlePrompt")
        public var singlePrompt: String?
        @Named("groupedTask")
        public var groupedTask: String?
        @Named("groupBy")
        public var groupBy: String?
        @Named("numberOfGroups")
        public var numberOfGroups: Int64?
        @Named("objectsPerGroup")
        public var objectsPerGroup: Int64?
        public var rerank: Weaviate.SearchRerank?
        public var certainty: Double?
        public var distance: Double?
        @Named("targetVector")
        public var targetVector: String?

        public init(
            vector: JSON,
            where: Weaviate.WhereFilter? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            autoLimit: Int64? = nil,
            returnProperties: [String]? = nil,
            returnReferences: [Weaviate.SearchReferenceSelector]? = nil,
            returnMetadata: [WeaviateContracts.API.Search.Request.NearVector.ReturnMetadata]? = nil,
            tenant: String? = nil,
            consistencyLevel: WeaviateContracts.API.Search.Request.NearVector.ConsistencyLevel? = nil,
            singlePrompt: String? = nil,
            groupedTask: String? = nil,
            groupBy: String? = nil,
            numberOfGroups: Int64? = nil,
            objectsPerGroup: Int64? = nil,
            rerank: Weaviate.SearchRerank? = nil,
            certainty: Double? = nil,
            distance: Double? = nil,
            targetVector: String? = nil
        ) {
            self.vector = vector
            self.`where` = `where`
            self.limit = limit
            self.offset = offset
            self.autoLimit = autoLimit
            self.returnProperties = returnProperties
            self.returnReferences = returnReferences
            self.returnMetadata = returnMetadata
            self.tenant = tenant
            self.consistencyLevel = consistencyLevel
            self.singlePrompt = singlePrompt
            self.groupedTask = groupedTask
            self.groupBy = groupBy
            self.numberOfGroups = numberOfGroups
            self.objectsPerGroup = objectsPerGroup
            self.rerank = rerank
            self.certainty = certainty
            self.distance = distance
            self.targetVector = targetVector
        }
    }
}

extension WeaviateContracts.API.Search.Request.Bm25.ReturnMetadata {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "distance": .distance
            case "certainty": .certainty
            case "score": .score
            case "explainScore": .explainScore
            case "creationTime": .creationTime
            case "lastUpdateTime": .lastUpdateTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .distance: "distance"
        case .certainty: "certainty"
        case .score: "score"
        case .explainScore: "explainScore"
        case .creationTime: "creationTime"
        case .lastUpdateTime: "lastUpdateTime"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Search.Request.Bm25.ConsistencyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE": .one
            case "QUORUM": .quorum
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .one: "ONE"
        case .quorum: "QUORUM"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Search.Request.Bm25 {
    public enum ReturnMetadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distance
        case certainty
        case score
        case explainScore
        case creationTime
        case lastUpdateTime
        case other(String)
    }
}

extension WeaviateContracts.API.Search.Request.Bm25 {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case one
        case quorum
        case all
        case other(String)
    }
}

extension WeaviateContracts.API.Search.Request.Hybrid.ReturnMetadata {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "distance": .distance
            case "certainty": .certainty
            case "score": .score
            case "explainScore": .explainScore
            case "creationTime": .creationTime
            case "lastUpdateTime": .lastUpdateTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .distance: "distance"
        case .certainty: "certainty"
        case .score: "score"
        case .explainScore: "explainScore"
        case .creationTime: "creationTime"
        case .lastUpdateTime: "lastUpdateTime"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Search.Request.Hybrid.ConsistencyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE": .one
            case "QUORUM": .quorum
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .one: "ONE"
        case .quorum: "QUORUM"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Search.Request.Hybrid.FusionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ranked": .ranked
            case "relativeScore": .relativeScore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ranked: "ranked"
        case .relativeScore: "relativeScore"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Search.Request.Hybrid {
    public enum ReturnMetadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distance
        case certainty
        case score
        case explainScore
        case creationTime
        case lastUpdateTime
        case other(String)
    }
}

extension WeaviateContracts.API.Search.Request.Hybrid {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case one
        case quorum
        case all
        case other(String)
    }
}

extension WeaviateContracts.API.Search.Request.Hybrid {
    public enum FusionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ranked
        case relativeScore
        case other(String)
    }
}

extension WeaviateContracts.API.Search.Request.NearObject.ReturnMetadata {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "distance": .distance
            case "certainty": .certainty
            case "score": .score
            case "explainScore": .explainScore
            case "creationTime": .creationTime
            case "lastUpdateTime": .lastUpdateTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .distance: "distance"
        case .certainty: "certainty"
        case .score: "score"
        case .explainScore: "explainScore"
        case .creationTime: "creationTime"
        case .lastUpdateTime: "lastUpdateTime"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Search.Request.NearObject.ConsistencyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE": .one
            case "QUORUM": .quorum
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .one: "ONE"
        case .quorum: "QUORUM"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Search.Request.NearObject {
    public enum ReturnMetadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distance
        case certainty
        case score
        case explainScore
        case creationTime
        case lastUpdateTime
        case other(String)
    }
}

extension WeaviateContracts.API.Search.Request.NearObject {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case one
        case quorum
        case all
        case other(String)
    }
}

extension WeaviateContracts.API.Search.Request.NearText.ReturnMetadata {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "distance": .distance
            case "certainty": .certainty
            case "score": .score
            case "explainScore": .explainScore
            case "creationTime": .creationTime
            case "lastUpdateTime": .lastUpdateTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .distance: "distance"
        case .certainty: "certainty"
        case .score: "score"
        case .explainScore: "explainScore"
        case .creationTime: "creationTime"
        case .lastUpdateTime: "lastUpdateTime"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Search.Request.NearText.ConsistencyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE": .one
            case "QUORUM": .quorum
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .one: "ONE"
        case .quorum: "QUORUM"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Search.Request.NearText {
    public enum ReturnMetadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distance
        case certainty
        case score
        case explainScore
        case creationTime
        case lastUpdateTime
        case other(String)
    }
}

extension WeaviateContracts.API.Search.Request.NearText {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case one
        case quorum
        case all
        case other(String)
    }
}

extension WeaviateContracts.API.Search.Request.NearVector.ReturnMetadata {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "distance": .distance
            case "certainty": .certainty
            case "score": .score
            case "explainScore": .explainScore
            case "creationTime": .creationTime
            case "lastUpdateTime": .lastUpdateTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .distance: "distance"
        case .certainty: "certainty"
        case .score: "score"
        case .explainScore: "explainScore"
        case .creationTime: "creationTime"
        case .lastUpdateTime: "lastUpdateTime"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Search.Request.NearVector.ConsistencyLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE": .one
            case "QUORUM": .quorum
            case "ALL": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .one: "ONE"
        case .quorum: "QUORUM"
        case .all: "ALL"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Search.Request.NearVector {
    public enum ReturnMetadata: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distance
        case certainty
        case score
        case explainScore
        case creationTime
        case lastUpdateTime
        case other(String)
    }
}

extension WeaviateContracts.API.Search.Request.NearVector {
    public enum ConsistencyLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case one
        case quorum
        case all
        case other(String)
    }
}
