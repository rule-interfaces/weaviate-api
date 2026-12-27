import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tenant: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("activityStatus")
        public var activityStatus: Weaviate.Tenant.ActivityStatus?

        public init(name: String? = nil, activityStatus: Weaviate.Tenant.ActivityStatus? = nil) {
            self.name = name
            self.activityStatus = activityStatus
        }
    }
}

extension Weaviate.Tenant.ActivityStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            case "OFFLOADED": .offloaded
            case "OFFLOADING": .offloading
            case "ONLOADING": .onloading
            case "HOT": .hot
            case "COLD": .cold
            case "FROZEN": .frozen
            case "FREEZING": .freezing
            case "UNFREEZING": .unfreezing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .offloaded: "OFFLOADED"
        case .offloading: "OFFLOADING"
        case .onloading: "ONLOADING"
        case .hot: "HOT"
        case .cold: "COLD"
        case .frozen: "FROZEN"
        case .freezing: "FREEZING"
        case .unfreezing: "UNFREEZING"
        case .other(let value): value
        }
    }
}

extension Weaviate.Tenant {
    public enum ActivityStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case offloaded
        case offloading
        case onloading
        case hot
        case cold
        case frozen
        case freezing
        case unfreezing
        case other(String)
    }
}
