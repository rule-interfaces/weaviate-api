public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Weaviate_Types

extension WeaviateContracts.API.Batch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct References: References.Interface, Sendable {
        public protocol Interface {
            func create(_ query: WeaviateContracts.API.Batch.References.Request.CreateQuery, _ request: [Weaviate.BatchReference]) async throws(Weaviate.Failure) -> [Weaviate.BatchReferenceResponse]
        }
    }
}

extension WeaviateContracts.API.Batch.References: HTTP.Interface {}

extension WeaviateContracts.API.Batch.References.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/batch/references"
        HTTP.Query.form(WeaviateContracts.API.Batch.References.Request.CreateQuery.self)
        HTTP.Body.json([Weaviate.BatchReference].self)
    }
}

extension WeaviateContracts.API.Batch.References {
    public enum Request {}
}

extension WeaviateContracts.API.Batch.References.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?

        public init(consistencyLevel: String? = nil) {
            self.consistencyLevel = consistencyLevel
        }
    }
}
