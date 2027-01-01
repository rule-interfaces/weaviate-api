public import Coder
public import IETF_RFC_9562
public import JSON
public import Weaviate_Types

extension Weaviate.Path.Search {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let collection: String
    }
}

extension Weaviate.Path.Search {
    public func callAsFunction(_ collection: String) -> Weaviate.Path.Search.Item { .init(contract: contract, collection: collection) }
}

extension Weaviate.Path.Search.Item {
    public func bm25(
        query: String,
        where: Weaviate.WhereFilter? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        autoLimit: Int64? = nil,
        returnProperties: [String]? = nil,
        returnReferences: [Weaviate.SearchReferenceSelector]? = nil,
        returnMetadata: [WeaviateContracts.API.Search.Request.Bm25.ReturnMetadata]? = nil,
        tenant: String? = nil,
        consistencyLevel: WeaviateContracts.API.Search.Request.Bm25.ConsistencyLevel? = nil,
        singlePrompt: String? = nil,
        groupedTask: String? = nil,
        groupBy: String? = nil,
        numberOfGroups: Int64? = nil,
        objectsPerGroup: Int64? = nil,
        rerank: Weaviate.SearchRerank? = nil,
        vectorIndexParams: Weaviate.SearchVectorIndexParams? = nil,
        targetVectorIndexParams: [String: Weaviate.SearchVectorIndexParams]? = nil,
        queryProperties: [String]? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.SearchResponse {
        try await self.contract.search.bm25(
            collection: self.collection,
            WeaviateContracts.API.Search.Request.Bm25(
                query: query,
                where: `where`,
                limit: limit,
                offset: offset,
                autoLimit: autoLimit,
                returnProperties: returnProperties,
                returnReferences: returnReferences,
                returnMetadata: returnMetadata,
                tenant: tenant,
                consistencyLevel: consistencyLevel,
                singlePrompt: singlePrompt,
                groupedTask: groupedTask,
                groupBy: groupBy,
                numberOfGroups: numberOfGroups,
                objectsPerGroup: objectsPerGroup,
                rerank: rerank,
                vectorIndexParams: vectorIndexParams,
                targetVectorIndexParams: targetVectorIndexParams,
                queryProperties: queryProperties
            )
        )
    }

    public func hybrid(
        query: String,
        where: Weaviate.WhereFilter? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        autoLimit: Int64? = nil,
        returnProperties: [String]? = nil,
        returnReferences: [Weaviate.SearchReferenceSelector]? = nil,
        returnMetadata: [WeaviateContracts.API.Search.Request.Hybrid.ReturnMetadata]? = nil,
        tenant: String? = nil,
        consistencyLevel: WeaviateContracts.API.Search.Request.Hybrid.ConsistencyLevel? = nil,
        singlePrompt: String? = nil,
        groupedTask: String? = nil,
        groupBy: String? = nil,
        numberOfGroups: Int64? = nil,
        objectsPerGroup: Int64? = nil,
        rerank: Weaviate.SearchRerank? = nil,
        vectorIndexParams: Weaviate.SearchVectorIndexParams? = nil,
        targetVectorIndexParams: [String: Weaviate.SearchVectorIndexParams]? = nil,
        alpha: Double? = nil,
        fusionType: WeaviateContracts.API.Search.Request.Hybrid.FusionType? = nil,
        maxVectorDistance: Double? = nil,
        queryProperties: [String]? = nil,
        targetVector: String? = nil,
        targetVectors: [String]? = nil,
        targetCombination: Weaviate.SearchTargetCombination? = nil,
        vector: JSON? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.SearchResponse {
        try await self.contract.search.hybrid(
            collection: self.collection,
            WeaviateContracts.API.Search.Request.Hybrid(
                query: query,
                where: `where`,
                limit: limit,
                offset: offset,
                autoLimit: autoLimit,
                returnProperties: returnProperties,
                returnReferences: returnReferences,
                returnMetadata: returnMetadata,
                tenant: tenant,
                consistencyLevel: consistencyLevel,
                singlePrompt: singlePrompt,
                groupedTask: groupedTask,
                groupBy: groupBy,
                numberOfGroups: numberOfGroups,
                objectsPerGroup: objectsPerGroup,
                rerank: rerank,
                vectorIndexParams: vectorIndexParams,
                targetVectorIndexParams: targetVectorIndexParams,
                alpha: alpha,
                fusionType: fusionType,
                maxVectorDistance: maxVectorDistance,
                queryProperties: queryProperties,
                targetVector: targetVector,
                targetVectors: targetVectors,
                targetCombination: targetCombination,
                vector: vector
            )
        )
    }

    public func nearObject(
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        where: Weaviate.WhereFilter? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        autoLimit: Int64? = nil,
        returnProperties: [String]? = nil,
        returnReferences: [Weaviate.SearchReferenceSelector]? = nil,
        returnMetadata: [WeaviateContracts.API.Search.Request.NearObject.ReturnMetadata]? = nil,
        tenant: String? = nil,
        consistencyLevel: WeaviateContracts.API.Search.Request.NearObject.ConsistencyLevel? = nil,
        singlePrompt: String? = nil,
        groupedTask: String? = nil,
        groupBy: String? = nil,
        numberOfGroups: Int64? = nil,
        objectsPerGroup: Int64? = nil,
        rerank: Weaviate.SearchRerank? = nil,
        vectorIndexParams: Weaviate.SearchVectorIndexParams? = nil,
        targetVectorIndexParams: [String: Weaviate.SearchVectorIndexParams]? = nil,
        certainty: Double? = nil,
        distance: Double? = nil,
        targetVector: String? = nil,
        targetVectors: [String]? = nil,
        targetCombination: Weaviate.SearchTargetCombination? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.SearchResponse {
        try await self.contract.search.nearObject(
            collection: self.collection,
            WeaviateContracts.API.Search.Request.NearObject(
                id: id,
                where: `where`,
                limit: limit,
                offset: offset,
                autoLimit: autoLimit,
                returnProperties: returnProperties,
                returnReferences: returnReferences,
                returnMetadata: returnMetadata,
                tenant: tenant,
                consistencyLevel: consistencyLevel,
                singlePrompt: singlePrompt,
                groupedTask: groupedTask,
                groupBy: groupBy,
                numberOfGroups: numberOfGroups,
                objectsPerGroup: objectsPerGroup,
                rerank: rerank,
                vectorIndexParams: vectorIndexParams,
                targetVectorIndexParams: targetVectorIndexParams,
                certainty: certainty,
                distance: distance,
                targetVector: targetVector,
                targetVectors: targetVectors,
                targetCombination: targetCombination
            )
        )
    }

    public func nearText(
        query: [String],
        where: Weaviate.WhereFilter? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        autoLimit: Int64? = nil,
        returnProperties: [String]? = nil,
        returnReferences: [Weaviate.SearchReferenceSelector]? = nil,
        returnMetadata: [WeaviateContracts.API.Search.Request.NearText.ReturnMetadata]? = nil,
        tenant: String? = nil,
        consistencyLevel: WeaviateContracts.API.Search.Request.NearText.ConsistencyLevel? = nil,
        singlePrompt: String? = nil,
        groupedTask: String? = nil,
        groupBy: String? = nil,
        numberOfGroups: Int64? = nil,
        objectsPerGroup: Int64? = nil,
        rerank: Weaviate.SearchRerank? = nil,
        vectorIndexParams: Weaviate.SearchVectorIndexParams? = nil,
        targetVectorIndexParams: [String: Weaviate.SearchVectorIndexParams]? = nil,
        certainty: Double? = nil,
        distance: Double? = nil,
        targetVector: String? = nil,
        targetVectors: [String]? = nil,
        targetCombination: Weaviate.SearchTargetCombination? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.SearchResponse {
        try await self.contract.search.nearText(
            collection: self.collection,
            WeaviateContracts.API.Search.Request.NearText(
                query: query,
                where: `where`,
                limit: limit,
                offset: offset,
                autoLimit: autoLimit,
                returnProperties: returnProperties,
                returnReferences: returnReferences,
                returnMetadata: returnMetadata,
                tenant: tenant,
                consistencyLevel: consistencyLevel,
                singlePrompt: singlePrompt,
                groupedTask: groupedTask,
                groupBy: groupBy,
                numberOfGroups: numberOfGroups,
                objectsPerGroup: objectsPerGroup,
                rerank: rerank,
                vectorIndexParams: vectorIndexParams,
                targetVectorIndexParams: targetVectorIndexParams,
                certainty: certainty,
                distance: distance,
                targetVector: targetVector,
                targetVectors: targetVectors,
                targetCombination: targetCombination
            )
        )
    }

    public func nearVector(
        where: Weaviate.WhereFilter? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        autoLimit: Int64? = nil,
        returnProperties: [String]? = nil,
        returnReferences: [Weaviate.SearchReferenceSelector]? = nil,
        returnMetadata: [WeaviateContracts.API.Search.Request.NearVector.ReturnMetadata]? = nil,
        tenant: String? = nil,
        consistencyLevel: WeaviateContracts.API.Search.Request.NearVector.ConsistencyLevel? = nil,
        singlePrompt: String? = nil,
        groupedTask: String? = nil,
        groupBy: String? = nil,
        numberOfGroups: Int64? = nil,
        objectsPerGroup: Int64? = nil,
        rerank: Weaviate.SearchRerank? = nil,
        vectorIndexParams: Weaviate.SearchVectorIndexParams? = nil,
        targetVectorIndexParams: [String: Weaviate.SearchVectorIndexParams]? = nil,
        vector: JSON? = nil,
        vectorPerTarget: [String: JSON]? = nil,
        certainty: Double? = nil,
        distance: Double? = nil,
        targetVector: String? = nil,
        targetVectors: [String]? = nil,
        targetCombination: Weaviate.SearchTargetCombination? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.SearchResponse {
        try await self.contract.search.nearVector(
            collection: self.collection,
            WeaviateContracts.API.Search.Request.NearVector(
                where: `where`,
                limit: limit,
                offset: offset,
                autoLimit: autoLimit,
                returnProperties: returnProperties,
                returnReferences: returnReferences,
                returnMetadata: returnMetadata,
                tenant: tenant,
                consistencyLevel: consistencyLevel,
                singlePrompt: singlePrompt,
                groupedTask: groupedTask,
                groupBy: groupBy,
                numberOfGroups: numberOfGroups,
                objectsPerGroup: objectsPerGroup,
                rerank: rerank,
                vectorIndexParams: vectorIndexParams,
                targetVectorIndexParams: targetVectorIndexParams,
                vector: vector,
                vectorPerTarget: vectorPerTarget,
                certainty: certainty,
                distance: distance,
                targetVector: targetVector,
                targetVectors: targetVectors,
                targetCombination: targetCombination
            )
        )
    }
}
