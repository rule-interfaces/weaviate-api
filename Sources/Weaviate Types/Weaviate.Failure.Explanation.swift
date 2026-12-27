import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var error: [Entry]?
        @Named("errorCode")
        public var code: String?
        public var message: String?

        public init(error: [Entry]? = nil, code: String? = nil, message: String? = nil) {
            self.error = error
            self.code = code
            self.message = message
        }
    }
}

extension Weaviate.Failure.Explanation {
    public var reason: String? {
        guard let error else { return message }
        let messages = error.compactMap(\.message)
        guard !messages.isEmpty else { return message }
        return messages.joined(separator: "\n")
    }
}
