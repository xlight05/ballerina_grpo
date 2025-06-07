import ballerina/test;

@test:Config { }
function testMakePalindromeEmpty() {
    string result = makePalindrome("");
    test:assertEquals(result, "", msg = "Empty string test failed");
}

@test:Config { }
function testMakePalindromeSingle() {
    string result = makePalindrome("x");
    test:assertEquals(result, "x", msg = "Single character test failed");
}

@test:Config { }
function testMakePalindromeXyz() {
    string result = makePalindrome("xyz");
    test:assertEquals(result, "xyzyx", msg = "xyz test failed");
}

@test:Config { }
function testMakePalindromeXyx() {
    string result = makePalindrome("xyx");
    test:assertEquals(result, "xyx", msg = "xyx test failed");
}

@test:Config { }
function testMakePalindromeJerry() {
    string result = makePalindrome("jerry");
    test:assertEquals(result, "jerryrrej", msg = "jerry test failed");
}