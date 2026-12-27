public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeoCoordinates: Hashable, Sendable, JSON.Coded {
        public var latitude: Double?
        public var longitude: Double?

        public init(latitude: Double? = nil, longitude: Double? = nil) {
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}
