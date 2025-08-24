import ballerina/test;

@test:Config { }
function testOddCountSingle() {
    string[] result = oddCount(["1234567"]);
    string[] expected = ["the number of odd elements 4n the str4ng 4 of the 4nput."];
    test:assertEquals(result, expected, msg = "Single string test failed");
}

@test:Config { }
function testOddCountMultiple() {
    string[] result = oddCount(["3", "11111111"]);
    string[] expected = ["the number of odd elements 1n the str1ng 1 of the 1nput.", "the number of odd elements 8n the str8ng 8 of the 8nput."];
    test:assertEquals(result, expected, msg = "Multiple strings test failed");
}

@test:Config { }
function testOddCountThreeElements() {
    string[] result = oddCount(["271", "137", "314"]);
    string[] expected = ["the number of odd elements 2n the str2ng 2 of the 2nput.", "the number of odd elements 3n the str3ng 3 of the 3nput.", "the number of odd elements 2n the str2ng 2 of the 2nput."];
    test:assertEquals(result, expected, msg = "Three elements test failed");
}