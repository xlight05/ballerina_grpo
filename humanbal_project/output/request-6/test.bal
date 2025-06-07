import ballerina/test;

@test:Config { }
function testParseNestedParens1() {
    int[] expected = [2, 3, 1, 3];
    int[] result = parseNestedParens("(()()) ((())) () ((())()())");
    test:assertEquals(result, expected, msg = "Failed for test case 1");
}

@test:Config { }
function testParseNestedParens2() {
    int[] expected = [1, 2, 3, 4];
    int[] result = parseNestedParens("() (()) ((())) (((()))");
    test:assertEquals(result, expected, msg = "Failed for test case 2");
}

@test:Config { }
function testParseNestedParens3() {
    int[] expected = [4];
    int[] result = parseNestedParens("(()(())((()))");
    test:assertEquals(result, expected, msg = "Failed for test case 3");
}