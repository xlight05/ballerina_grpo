import ballerina/test;

@test:Config { }
function testEmptyString() {
    int result = countDistinctCharacters("");
    test:assertEquals(result, 0, msg = "Empty string should return 0");
}

@test:Config { }
function testSimpleString() {
    int result = countDistinctCharacters("abcde");
    test:assertEquals(result, 5, msg = "Simple string test failed");
}

@test:Config { }
function testRepeatedCharacters() {
    int result = countDistinctCharacters("abcdecadeCADE");
    test:assertEquals(result, 5, msg = "Repeated characters test failed");
}

@test:Config { }
function testSameCharacterDifferentCase() {
    int result = countDistinctCharacters("aaaaAAAAaaaa");
    test:assertEquals(result, 1, msg = "Same character different case test failed");
}

@test:Config { }
function testComplexString() {
    int result = countDistinctCharacters("Jerry jERRY JeRRRY");
    test:assertEquals(result, 5, msg = "Complex string test failed");
}