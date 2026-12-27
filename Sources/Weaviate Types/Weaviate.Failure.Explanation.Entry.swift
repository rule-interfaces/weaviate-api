import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate.Failure.Explanation {
    @Coded(nulls: .omitted)
    @frozen public struct Entry: JSON.Coded, Hashable, Sendable {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}
