import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhereFilterGeoRange: Hashable, Sendable, JSON.Coded {
        @Named("geoCoordinates")
        public var geoCoordinates: Weaviate.GeoCoordinates?
        public var distance: Weaviate.WhereFilterGeoRange.Distance?

        public init(geoCoordinates: Weaviate.GeoCoordinates? = nil, distance: Weaviate.WhereFilterGeoRange.Distance? = nil) {
            self.geoCoordinates = geoCoordinates
            self.distance = distance
        }
    }
}

extension Weaviate.WhereFilterGeoRange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Distance: Hashable, Sendable, JSON.Coded {
        public var max: Double?

        public init(max: Double? = nil) {
            self.max = max
        }
    }
}
