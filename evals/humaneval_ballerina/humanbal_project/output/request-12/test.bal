import ballerina/test;

@test:Config { }
function testLongestEmpty() {
    string result = longest([]);
    test:assertEquals(result, "", msg = "Empty array should return empty string");
}

@test:Config { }
function testLongestSameLength() {
    string result = longest(["x", "y", "z"]);
    test:assertEquals(result, "x", msg = "Should return first string when all have same length");
}

@test:Config { }
function testLongestDifferentLengths() {
    string result = longest(["x", "yyy", "zzzz", "www", "kkkk", "abc"]);
    test:assertEquals(result, "zzzz", msg = "Should return first occurrence of longest string");
}