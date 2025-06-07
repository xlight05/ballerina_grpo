import ballerina/test;

@test:Config { }
function testIsPalindromeEmpty() {
    test:assertEquals(isPalindrome(""), true, msg = "Empty string should be palindrome");
}

@test:Config { }
function testIsPalindromeAba() {
    test:assertEquals(isPalindrome("aba"), true, msg = "aba should be palindrome");
}

@test:Config { }
function testIsPalindromeAaaaa() {
    test:assertEquals(isPalindrome("aaaaa"), true, msg = "aaaaa should be palindrome");
}

@test:Config { }
function testIsPalindromeZbcd() {
    test:assertEquals(isPalindrome("zbcd"), false, msg = "zbcd should not be palindrome");
}

@test:Config { }
function testIsPalindromeXywyx() {
    test:assertEquals(isPalindrome("xywyx"), true, msg = "xywyx should be palindrome");
}

@test:Config { }
function testIsPalindromeXywyz() {
    test:assertEquals(isPalindrome("xywyz"), false, msg = "xywyz should not be palindrome");
}

@test:Config { }
function testIsPalindromeXywzx() {
    test:assertEquals(isPalindrome("xywzx"), false, msg = "xywzx should not be palindrome");
}