import ballerina/test;

@test:Config { }
function testEmptyString() {
    string[] result = allPrefixes("");
    string[] expected = [];
    test:assertEquals(result, expected, msg = "Empty string should return empty array");
}

@test:Config { }
function testRegularString() {
    string[] result = allPrefixes("asdfgh");
    string[] expected = ["a", "as", "asd", "asdf", "asdfg", "asdfgh"];
    test:assertEquals(result, expected, msg = "Regular string prefixes not correct");
}

@test:Config { }
function testRepeatedCharacters() {
    string[] result = allPrefixes("WWW");
    string[] expected = ["W", "WW", "WWW"];
    test:assertEquals(result, expected, msg = "Repeated characters prefixes not correct");
}