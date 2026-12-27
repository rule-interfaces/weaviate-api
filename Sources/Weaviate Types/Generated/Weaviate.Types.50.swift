import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreConfig: Hashable, Sendable, JSON.Coded {
        @Named("Endpoint")
        public var endpoint: String?
        @Named("Bucket")
        public var bucket: String?
        @Named("Path")
        public var path: String?
        @Named("CPUPercentage")
        public var cpuPercentage: Int64?
        @Named("rolesOptions")
        public var rolesOptions: Weaviate.RestoreConfig.RolesOptions?
        @Named("usersOptions")
        public var usersOptions: Weaviate.RestoreConfig.UsersOptions?

        public init(
            endpoint: String? = nil,
            bucket: String? = nil,
            path: String? = nil,
            cpuPercentage: Int64? = nil,
            rolesOptions: Weaviate.RestoreConfig.RolesOptions? = nil,
            usersOptions: Weaviate.RestoreConfig.UsersOptions? = nil
        ) {
            self.endpoint = endpoint
            self.bucket = bucket
            self.path = path
            self.cpuPercentage = cpuPercentage
            self.rolesOptions = rolesOptions
            self.usersOptions = usersOptions
        }
    }
}

extension Weaviate.RestoreConfig.RolesOptions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "noRestore": .noRestore
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noRestore: "noRestore"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Weaviate.RestoreConfig.UsersOptions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "noRestore": .noRestore
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noRestore: "noRestore"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Weaviate.RestoreConfig {
    public enum RolesOptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noRestore
        case all
        case other(String)
    }
}

extension Weaviate.RestoreConfig {
    public enum UsersOptions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noRestore
        case all
        case other(String)
    }
}
