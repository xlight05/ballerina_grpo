import ballerina/test;

@test:Config { }
function testParseMusic() {
    test:assertEquals(parseMusic(""), [], msg = "Empty string test failed");
    test:assertEquals(parseMusic("o o o o"), [4, 4, 4, 4], msg = "Whole notes test failed");
    test:assertEquals(parseMusic(".| .| .| .|"), [1, 1, 1, 1], msg = "Quarter notes test failed");
    test:assertEquals(parseMusic("o| o| .| .| o o o o"), [2, 2, 1, 1, 4, 4, 4, 4], msg = "Mixed notes test failed");
    test:assertEquals(parseMusic("o| .| o| .| o o| o o|"), [2, 1, 2, 1, 4, 2, 4, 2], msg = "Complex mixed notes test failed");
}