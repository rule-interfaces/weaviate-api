public import Weaviate

extension Weaviate.API {
    public enum Laws {}
}

extension Weaviate.API.Laws {
    public static func reads(_ call: Weaviate.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Weaviate.API.router)
    }
}
