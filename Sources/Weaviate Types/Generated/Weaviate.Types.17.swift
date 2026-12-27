import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferenceMetaClassification: Hashable, Sendable, JSON.Coded {
        @Named("overallCount")
        public var overallCount: Double?
        @Named("winningCount")
        public var winningCount: Double?
        @Named("losingCount")
        public var losingCount: Double?
        @Named("closestOverallDistance")
        public var closestOverallDistance: Double?
        @Named("winningDistance")
        public var winningDistance: Double?
        @Named("meanWinningDistance")
        public var meanWinningDistance: Double?
        @Named("closestWinningDistance")
        public var closestWinningDistance: Double?
        @Named("closestLosingDistance")
        public var closestLosingDistance: Double?
        @Named("losingDistance")
        public var losingDistance: Double?
        @Named("meanLosingDistance")
        public var meanLosingDistance: Double?

        public init(
            overallCount: Double? = nil,
            winningCount: Double? = nil,
            losingCount: Double? = nil,
            closestOverallDistance: Double? = nil,
            winningDistance: Double? = nil,
            meanWinningDistance: Double? = nil,
            closestWinningDistance: Double? = nil,
            closestLosingDistance: Double? = nil,
            losingDistance: Double? = nil,
            meanLosingDistance: Double? = nil
        ) {
            self.overallCount = overallCount
            self.winningCount = winningCount
            self.losingCount = losingCount
            self.closestOverallDistance = closestOverallDistance
            self.winningDistance = winningDistance
            self.meanWinningDistance = meanWinningDistance
            self.closestWinningDistance = closestWinningDistance
            self.closestLosingDistance = closestLosingDistance
            self.losingDistance = losingDistance
            self.meanLosingDistance = meanLosingDistance
        }
    }
}
