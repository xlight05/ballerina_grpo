import ballerina/test;

@test:Config {}
function testSortEven1() {
    int[] result = sortEven([1, 2, 3]);
    int[] expected = [1, 2, 3];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config {}
function testSortEven2() {
    int[] result = sortEven([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10]);
    int[] expected = [-10, 3, -5, 2, -3, 3, 5, 0, 9, 1, 123];
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config {}
function testSortEven3() {
    int[] result = sortEven([5, 8, -12, 4, 23, 2, 3, 11, 12, -10]);
    int[] expected = [-12, 8, 3, 4, 5, 2, 12, 11, 23, -10];
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}