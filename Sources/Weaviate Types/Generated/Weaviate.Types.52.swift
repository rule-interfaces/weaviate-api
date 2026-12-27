import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupConfig: Hashable, Sendable, JSON.Coded {
        @Named("Endpoint")
        public var endpoint: String?
        @Named("Bucket")
        public var bucket: String?
        @Named("Path")
        public var path: String?
        @Named("CPUPercentage")
        public var cpuPercentage: Int64?
        @Named("ChunkSize")
        public var chunkSize: Int64?
        @Named("CompressionLevel")
        public var compressionLevel: Weaviate.BackupConfig.CompressionLevel?
        @Named("dedupeReplicas")
        public var dedupeReplicas: Bool?
        @Named("dedupeConvergenceTimeoutSeconds")
        public var dedupeConvergenceTimeoutSeconds: Int64?

        public init(
            endpoint: String? = nil,
            bucket: String? = nil,
            path: String? = nil,
            cpuPercentage: Int64? = nil,
            chunkSize: Int64? = nil,
            compressionLevel: Weaviate.BackupConfig.CompressionLevel? = nil,
            dedupeReplicas: Bool? = nil,
            dedupeConvergenceTimeoutSeconds: Int64? = nil
        ) {
            self.endpoint = endpoint
            self.bucket = bucket
            self.path = path
            self.cpuPercentage = cpuPercentage
            self.chunkSize = chunkSize
            self.compressionLevel = compressionLevel
            self.dedupeReplicas = dedupeReplicas
            self.dedupeConvergenceTimeoutSeconds = dedupeConvergenceTimeoutSeconds
        }
    }
}

extension Weaviate.BackupConfig.CompressionLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DefaultCompression": .defaultCompression
            case "BestSpeed": .bestSpeed
            case "BestCompression": .bestCompression
            case "ZstdDefaultCompression": .zstdDefaultCompression
            case "ZstdBestSpeed": .zstdBestSpeed
            case "ZstdBestCompression": .zstdBestCompression
            case "NoCompression": .noCompression
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .defaultCompression: "DefaultCompression"
        case .bestSpeed: "BestSpeed"
        case .bestCompression: "BestCompression"
        case .zstdDefaultCompression: "ZstdDefaultCompression"
        case .zstdBestSpeed: "ZstdBestSpeed"
        case .zstdBestCompression: "ZstdBestCompression"
        case .noCompression: "NoCompression"
        case .other(let value): value
        }
    }
}

extension Weaviate.BackupConfig {
    public enum CompressionLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case defaultCompression
        case bestSpeed
        case bestCompression
        case zstdDefaultCompression
        case zstdBestSpeed
        case zstdBestCompression
        case noCompression
        case other(String)
    }
}
