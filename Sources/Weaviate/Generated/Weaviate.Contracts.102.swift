public import Coder
public import IETF_RFC_9562
public import Weaviate_Types

extension Weaviate.Path.Objects {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Weaviate.Path.Objects {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Weaviate.Path.Objects.Item { .init(contract: contract, id: id) }
}

extension Weaviate.Path.Objects.Item {
    public func get(include: String? = nil) async throws(Weaviate.Failure) -> Weaviate.Object {
        try await self.contract.objects.get(id: self.id, WeaviateContracts.API.Objects.Request.GetIdQuery(include: include))
    }

    public func replace(_ query: WeaviateContracts.API.Objects.Request.ReplaceIdQuery, _ request: WeaviateContracts.API.Objects.Request.ReplaceId) async throws(Weaviate.Failure) -> Weaviate.Object {
        try await self.contract.objects.replace(id: self.id, query, request)
    }

    public func update(_ query: WeaviateContracts.API.Objects.Request.UpdateIdQuery, _ request: WeaviateContracts.API.Objects.Request.UpdateId) async throws(Weaviate.Failure) {
        try await self.contract.objects.update(id: self.id, query, request)
    }

    public func delete(consistencyLevel: String? = nil, tenant: String? = nil) async throws(Weaviate.Failure) {
        try await self.contract.objects.delete(id: self.id, WeaviateContracts.API.Objects.Request.DeleteIdQuery(consistencyLevel: consistencyLevel, tenant: tenant))
    }

    public func head() async throws(Weaviate.Failure) { try await self.contract.objects.head(id: self.id) }
}
