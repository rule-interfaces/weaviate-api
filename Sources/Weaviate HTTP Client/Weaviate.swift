#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Weaviate

    extension Weaviate {
        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            key: Weaviate.Key? = nil,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let placed = client.origin(origin)
            guard let key else { return placed }
            return try placed.bearer(token: key.description)
        }
    }
#endif
