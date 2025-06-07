import ballerina/test;

@test:Config { }
function testSameChars1() {
    boolean result = sameChars("eabcdzzzz", "dddzzzzzzzddeddabc");
    test:assertTrue(result, msg = "Test case 1 failed");
}

@test:Config { }
function testSameChars2() {
    boolean result = sameChars("abcd", "dddddddabc");
    test:assertTrue(result, msg = "Test case 2 failed");
}

@test:Config { }
function testSameChars3() {
    boolean result = sameChars("dddddddabc", "abcd");
    test:assertTrue(result, msg = "Test case 3 failed");
}

@test:Config { }
function testSameChars4() {
    boolean result = sameChars("eabcd", "dddddddabc");
    test:assertFalse(result, msg = "Test case 4 failed");
}

@test:Config { }
function testSameChars5() {
    boolean result = sameChars("abcd", "dddddddabcf");
    test:assertFalse(result, msg = "Test case 5 failed");
}

@test:Config { }
function testSameChars6() {
    boolean result = sameChars("eabcdzzzz", "dddzzzzzzzddddabc");
    test:assertFalse(result, msg = "Test case 6 failed");
}

@test:Config { }
function testSameChars7() {
    boolean result = sameChars("aabb", "aaccc");
    test:assertFalse(result, msg = "Test case 7 failed");
}