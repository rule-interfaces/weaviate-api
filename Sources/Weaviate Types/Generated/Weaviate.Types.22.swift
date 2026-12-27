import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhereFilter: Hashable, Sendable, JSON.Coded {
        public var operands: [Weaviate.WhereFilter]?
        public var `operator`: Weaviate.WhereFilter.Operator?
        public var path: [String]?
        @Named("valueInt")
        public var valueInt: Int64?
        @Named("valueNumber")
        public var valueNumber: Double?
        @Named("valueBoolean")
        public var valueBoolean: Bool?
        @Named("valueString")
        public var valueString: String?
        @Named("valueText")
        public var valueText: String?
        @Named("valueDate")
        public var valueDate: String?
        @Named("valueIntArray")
        public var valueIntArray: [Int64]?
        @Named("valueNumberArray")
        public var valueNumberArray: [Double]?
        @Named("valueBooleanArray")
        public var valueBooleanArray: [Bool]?
        @Named("valueStringArray")
        public var valueStringArray: [String]?
        @Named("valueTextArray")
        public var valueTextArray: [String]?
        @Named("valueDateArray")
        public var valueDateArray: [String]?
        @Named("valueGeoRange")
        public var valueGeoRange: Weaviate.WhereFilterGeoRange?

        public init(
            operands: [Weaviate.WhereFilter]? = nil,
            operator: Weaviate.WhereFilter.Operator? = nil,
            path: [String]? = nil,
            valueInt: Int64? = nil,
            valueNumber: Double? = nil,
            valueBoolean: Bool? = nil,
            valueString: String? = nil,
            valueText: String? = nil,
            valueDate: String? = nil,
            valueIntArray: [Int64]? = nil,
            valueNumberArray: [Double]? = nil,
            valueBooleanArray: [Bool]? = nil,
            valueStringArray: [String]? = nil,
            valueTextArray: [String]? = nil,
            valueDateArray: [String]? = nil,
            valueGeoRange: Weaviate.WhereFilterGeoRange? = nil
        ) {
            self.operands = operands
            self.`operator` = `operator`
            self.path = path
            self.valueInt = valueInt
            self.valueNumber = valueNumber
            self.valueBoolean = valueBoolean
            self.valueString = valueString
            self.valueText = valueText
            self.valueDate = valueDate
            self.valueIntArray = valueIntArray
            self.valueNumberArray = valueNumberArray
            self.valueBooleanArray = valueBooleanArray
            self.valueStringArray = valueStringArray
            self.valueTextArray = valueTextArray
            self.valueDateArray = valueDateArray
            self.valueGeoRange = valueGeoRange
        }
    }
}

extension Weaviate.WhereFilter.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "And": .and
            case "Or": .or
            case "Equal": .equal
            case "Like": .like
            case "NotEqual": .notEqual
            case "GreaterThan": .greaterThan
            case "GreaterThanEqual": .greaterThanEqual
            case "LessThan": .lessThan
            case "LessThanEqual": .lessThanEqual
            case "WithinGeoRange": .withinGeoRange
            case "IsNull": .isNull
            case "ContainsAny": .containsAny
            case "ContainsAll": .containsAll
            case "ContainsNone": .containsNone
            case "Not": .not
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "And"
        case .or: "Or"
        case .equal: "Equal"
        case .like: "Like"
        case .notEqual: "NotEqual"
        case .greaterThan: "GreaterThan"
        case .greaterThanEqual: "GreaterThanEqual"
        case .lessThan: "LessThan"
        case .lessThanEqual: "LessThanEqual"
        case .withinGeoRange: "WithinGeoRange"
        case .isNull: "IsNull"
        case .containsAny: "ContainsAny"
        case .containsAll: "ContainsAll"
        case .containsNone: "ContainsNone"
        case .not: "Not"
        case .other(let value): value
        }
    }
}

extension Weaviate.WhereFilter {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case equal
        case like
        case notEqual
        case greaterThan
        case greaterThanEqual
        case lessThan
        case lessThanEqual
        case withinGeoRange
        case isNull
        case containsAny
        case containsAll
        case containsNone
        case not
        case other(String)
    }
}
