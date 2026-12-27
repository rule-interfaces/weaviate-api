import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexUpdateResponse: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String?
        public var status: String?

        public init(taskId: String? = nil, status: String? = nil) {
            self.taskId = taskId
            self.status = status
        }
    }
}
