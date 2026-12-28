public import Square

extension Square.API {
    public enum Laws {}
}

extension Square.API.Laws {
    public static func reads(_ call: Square.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Square.API.router)
    }
}
