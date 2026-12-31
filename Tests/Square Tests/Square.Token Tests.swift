import Square
import Testing

@Suite struct `Square.Token Tests` {}

extension `Square.Token Tests` {
    @Test
    func `a token shows its text neither when printed nor when mirrored`() {
        let token = Square.Token("EAAAEOuLQObrVwJvCvoio3H13b8Ssqz1ighmTBKZvIENW9qxirKGHkqsGcPBC1uN")

        #expect(token.text == "EAAAEOuLQObrVwJvCvoio3H13b8Ssqz1ighmTBKZvIENW9qxirKGHkqsGcPBC1uN")
        #expect("\(token)" == "hidden")
        #expect(Mirror(reflecting: token).children.isEmpty)
    }
}
