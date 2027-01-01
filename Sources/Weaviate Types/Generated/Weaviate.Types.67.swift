public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTargetCombination: Hashable, Sendable, JSON.Coded {
        public var method: Weaviate.SearchTargetCombination.Method?
        public var weights: [String: Double]?

        public init(method: Weaviate.SearchTargetCombination.Method? = nil, weights: [String: Double]? = nil) {
            self.method = method
            self.weights = weights
        }
    }
}

extension Weaviate.SearchTargetCombination.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sum": .sum
            case "average": .average
            case "minimum": .minimum
            case "manualWeights": .manualWeights
            case "relativeScore": .relativeScore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sum: "sum"
        case .average: "average"
        case .minimum: "minimum"
        case .manualWeights: "manualWeights"
        case .relativeScore: "relativeScore"
        case .other(let value): value
        }
    }
}

extension Weaviate.SearchTargetCombination {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sum
        case average
        case minimum
        case manualWeights
        case relativeScore
        case other(String)
    }
}
