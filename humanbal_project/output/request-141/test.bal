import ballerina/test;

@test:Config { }
function testOrderByPoints1() {
    int[] result = orderByPoints([1, 11, -1, -11, -12]);
    int[] expected = [-1, -11, 1, -12, 11];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config { }
function testOrderByPoints2() {
    int[] result = orderByPoints([1234, 423, 463, 145, 2, 423, 423, 53, 6, 37, 3457, 3, 56, 0, 46]);
    int[] expected = [0, 2, 3, 6, 53, 423, 423, 423, 1234, 145, 37, 46, 56, 463, 3457];
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config { }
function testOrderByPoints3() {
    int[] result = orderByPoints([]);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}

@test:Config { }
function testOrderByPoints4() {
    int[] result = orderByPoints([1, -11, -32, 43, 54, -98, 2, -3]);
    int[] expected = [-3, -32, -98, -11, 1, 2, 43, 54];
    test:assertEquals(result, expected, msg = "Test case 4 failed");
}

@test:Config { }
function testOrderByPoints5() {
    int[] result = orderByPoints([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]);
    int[] expected = [1, 10, 2, 11, 3, 4, 5, 6, 7, 8, 9];
    test:assertEquals(result, expected, msg = "Test case 5 failed");
}

@test:Config { }
function testOrderByPoints6() {
    int[] result = orderByPoints([0, 6, 6, -76, -21, 23, 4]);
    int[] expected = [-76, -21, 0, 4, 23, 6, 6];
    test:assertEquals(result, expected, msg = "Test case 6 failed");
}