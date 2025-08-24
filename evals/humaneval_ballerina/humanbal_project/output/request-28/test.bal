import ballerina/test;

@test:Config { }
function testConcatenateEmpty() {
    string result = concatenate([]);
    test:assertEquals(result, "", msg = "Empty array concatenation failed");
}

@test:Config { }
function testConcatenateThreeStrings() {
    string result = concatenate(["x", "y", "z"]);
    test:assertEquals(result, "xyz", msg = "Three strings concatenation failed");
}

@test:Config { }
function testConcatenateFiveStrings() {
    string result = concatenate(["x", "y", "z", "w", "k"]);
    test:assertEquals(result, "xyzwk", msg = "Five strings concatenation failed");
}