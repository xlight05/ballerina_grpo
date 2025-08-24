import ballerina/test;

@test:Config { }
function testReverseDelete1() {
    [string, boolean] result = reverseDelete("abcde", "ae");
    test:assertEquals(result, ["bcd", false], msg = "Test case 1 failed");
}

@test:Config { }
function testReverseDelete2() {
    [string, boolean] result = reverseDelete("abcdef", "b");
    test:assertEquals(result, ["acdef", false], msg = "Test case 2 failed");
}

@test:Config { }
function testReverseDelete3() {
    [string, boolean] result = reverseDelete("abcdedcba", "ab");
    test:assertEquals(result, ["cdedc", true], msg = "Test case 3 failed");
}

@test:Config { }
function testReverseDelete4() {
    [string, boolean] result = reverseDelete("dwik", "w");
    test:assertEquals(result, ["dik", false], msg = "Test case 4 failed");
}

@test:Config { }
function testReverseDelete5() {
    [string, boolean] result = reverseDelete("a", "a");
    test:assertEquals(result, ["", true], msg = "Test case 5 failed");
}

@test:Config { }
function testReverseDelete6() {
    [string, boolean] result = reverseDelete("abcdedcba", "");
    test:assertEquals(result, ["abcdedcba", true], msg = "Test case 6 failed");
}

@test:Config { }
function testReverseDelete7() {
    [string, boolean] result = reverseDelete("abcdedcba", "v");
    test:assertEquals(result, ["abcdedcba", true], msg = "Test case 7 failed");
}

@test:Config { }
function testReverseDelete8() {
    [string, boolean] result = reverseDelete("vabba", "v");
    test:assertEquals(result, ["abba", true], msg = "Test case 8 failed");
}

@test:Config { }
function testReverseDelete9() {
    [string, boolean] result = reverseDelete("mamma", "mia");
    test:assertEquals(result, ["", true], msg = "Test case 9 failed");
}