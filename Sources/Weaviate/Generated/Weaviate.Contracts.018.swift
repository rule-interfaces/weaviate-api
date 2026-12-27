public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Weaviate_Types

extension WeaviateContracts.API.Experimental {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExportDbUsers: ExportDbUsers.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Weaviate.Failure) -> Weaviate.UserExportResponse
        }
    }
}

extension WeaviateContracts.API.Experimental.ExportDbUsers: HTTP.Interface {}

extension WeaviateContracts.API.Experimental.ExportDbUsers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/experimental/export-db-users"
    }
}
