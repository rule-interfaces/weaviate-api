public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Namespace: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var homeNodes: [String]?
        public var homeNode: String?
        public var state: Weaviate.Namespace.State?

        public init(name: String? = nil, homeNodes: [String]? = nil, homeNode: String? = nil, state: Weaviate.Namespace.State? = nil) {
            self.name = name
            self.homeNodes = homeNodes
            self.homeNode = homeNode
            self.state = state
        }
    }
}

extension Weaviate.Namespace.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "suspended": .suspended
            case "resuming": .resuming
            case "deleting": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .suspended: "suspended"
        case .resuming: "resuming"
        case .deleting: "deleting"
        case .other(let value): value
        }
    }
}

extension Weaviate.Namespace {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suspended
        case resuming
        case deleting
        case other(String)
    }
}
