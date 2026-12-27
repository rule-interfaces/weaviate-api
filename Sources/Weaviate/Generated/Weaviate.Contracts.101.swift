public import Coder
public import IETF_RFC_9562
public import JSON
public import Weaviate_Types

extension Weaviate.Path.Objects {
    public struct Validate: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Objects {
    public var validate: Weaviate.Path.Objects.Validate { .init(contract: contract) }
}

extension Weaviate.Path.Objects.Validate {
    public func create(
        class: String? = nil,
        vectorWeights: JSON? = nil,
        properties: JSON? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        creationTimeUnix: Int64? = nil,
        lastUpdateTimeUnix: Int64? = nil,
        vector: [Double]? = nil,
        vectors: [String: JSON]? = nil,
        tenant: String? = nil,
        additional: [String: JSON]? = nil
    ) async throws(Weaviate.Failure) {
        try await self.contract.objects.validate.create(
            WeaviateContracts.API.Objects.Validate.Request.Create(
                class: `class`,
                vectorWeights: vectorWeights,
                properties: properties,
                id: id,
                creationTimeUnix: creationTimeUnix,
                lastUpdateTimeUnix: lastUpdateTimeUnix,
                vector: vector,
                vectors: vectors,
                tenant: tenant,
                additional: additional
            )
        )
    }
}
