import ballerina/test;

@test:Config { }
function testSortThird1() {
    int[] result = sortThird([5, 6, 3, 4, 8, 9, 2]);
    int[] expected = [2, 6, 3, 4, 8, 9, 5];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config { }
function testSortThird2() {
    int[] result = sortThird([5, 8, 3, 4, 6, 9, 2]);
    int[] expected = [2, 8, 3, 4, 6, 9, 5];
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config { }
function testSortThird3() {
    int[] result = sortThird([5, 6, 9, 4, 8, 3, 2]);
    int[] expected = [2, 6, 9, 4, 8, 3, 5];
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}

@test:Config { }
function testSortThird4() {
    int[] result = sortThird([5, 6, 3, 4, 8, 9, 2, 1]);
    int[] expected = [2, 6, 3, 4, 8, 9, 5, 1];
    test:assertEquals(result, expected, msg = "Test case 4 failed");
}