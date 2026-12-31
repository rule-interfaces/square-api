import Square
import Testing

@Suite struct `Square.Secret Tests` {}

extension `Square.Secret Tests` {
    @Test
    func `a secret shows its text neither when printed nor when mirrored`() {
        let secret = Square.Secret("sq0csp-0p9h7g6f4s3s3s3-4a3ardgwa6ADRDJDDKUFYD")

        #expect(secret.text == "sq0csp-0p9h7g6f4s3s3s3-4a3ardgwa6ADRDJDDKUFYD")
        #expect("\(secret)" == "hidden")
        #expect(Mirror(reflecting: secret).children.isEmpty)
    }
}
