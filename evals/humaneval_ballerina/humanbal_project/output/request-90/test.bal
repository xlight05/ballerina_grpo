import ballerina/test;

@test:Config { }
function testEncode1() {
    string result = encode("TEST");
    test:assertEquals(result, "tgst", msg = "TEST encoding failed");
}

@test:Config { }
function testEncode2() {
    string result = encode("Mudasir");
    test:assertEquals(result, "mWDCSKR", msg = "Mudasir encoding failed");
}

@test:Config { }
function testEncode3() {
    string result = encode("YES");
    test:assertEquals(result, "ygs", msg = "YES encoding failed");
}

@test:Config { }
function testEncode4() {
    string result = encode("This is a message");
    test:assertEquals(result, "tHKS KS C MGSSCGG", msg = "This is a message encoding failed");
}

@test:Config { }
function testEncode5() {
    string result = encode("I DoNt KnOw WhAt tO WrItE");
    test:assertEquals(result, "k dQnT kNqW wHcT Tq wRkTg", msg = "I DoNt KnOw WhAt tO WrItE encoding failed");
}