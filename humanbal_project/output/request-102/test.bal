import ballerina/test;

@test:Config { }
function testByLength1() {
    string[] result = byLength([2, 1, 1, 4, 5, 8, 2, 3]);
    string[] expected = ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config { }
function testByLength2() {
    string[] result = byLength([]);
    string[] expected = [];
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config { }
function testByLength3() {
    string[] result = byLength([1, -1, 55]);
    string[] expected = ["One"];
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}

@test:Config { }
function testByLength4() {
    string[] result = byLength([1, -1, 3, 2]);
    string[] expected = ["Three", "Two", "One"];
    test:assertEquals(result, expected, msg = "Test case 4 failed");
}

@test:Config { }
function testByLength5() {
    string[] result = byLength([9, 4, 8]);
    string[] expected = ["Nine", "Eight", "Four"];
    test:assertEquals(result, expected, msg = "Test case 5 failed");
}