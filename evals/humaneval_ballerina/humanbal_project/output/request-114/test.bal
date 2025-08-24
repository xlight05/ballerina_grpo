import ballerina/test;

@test:Config { }
function testSelectWords1() {
    string[] result = selectWords("Mary had a little lamb", 4);
    string[] expected = ["little"];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config { }
function testSelectWords2() {
    string[] result = selectWords("Mary had a little lamb", 3);
    string[] expected = ["Mary", "lamb"];
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config { }
function testSelectWords3() {
    string[] result = selectWords("simple white space", 2);
    string[] expected = [];
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}

@test:Config { }
function testSelectWords4() {
    string[] result = selectWords("Hello world", 4);
    string[] expected = ["world"];
    test:assertEquals(result, expected, msg = "Test case 4 failed");
}

@test:Config { }
function testSelectWords5() {
    string[] result = selectWords("Uncle sam", 3);
    string[] expected = ["Uncle"];
    test:assertEquals(result, expected, msg = "Test case 5 failed");
}

@test:Config { }
function testSelectWords6() {
    string[] result = selectWords("", 4);
    string[] expected = [];
    test:assertEquals(result, expected, msg = "Test case 6 failed");
}

@test:Config { }
function testSelectWords7() {
    string[] result = selectWords("a b c d e f", 1);
    string[] expected = ["b", "c", "d", "f"];
    test:assertEquals(result, expected, msg = "Test case 7 failed");
}