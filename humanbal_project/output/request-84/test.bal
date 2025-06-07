import ballerina/test;

@test:Config {}
function testGetRow1() {
    int[][] result = getRow([[1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 1, 6], [1, 2, 3, 4, 5, 1]], 1);
    int[][] expected = [[0, 0], [1, 4], [1, 0], [2, 5], [2, 0]];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config {}
function testGetRow2() {
    int[][] result = getRow([[1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6]], 2);
    int[][] expected = [[0, 1], [1, 1], [2, 1], [3, 1], [4, 1], [5, 1]];
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config {}
function testGetRow3() {
    int[][] result = getRow([[1, 2, 3, 4, 5, 6], [1, 2, 3, 4, 5, 6], [1, 1, 3, 4, 5, 6], [1, 2, 1, 4, 5, 6], [1, 2, 3, 1, 5, 6], [1, 2, 3, 4, 1, 6], [1, 2, 3, 4, 5, 1]], 1);
    int[][] expected = [[0, 0], [1, 0], [2, 1], [2, 0], [3, 2], [3, 0], [4, 3], [4, 0], [5, 4], [5, 0], [6, 5], [6, 0]];
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}

@test:Config {}
function testGetRow4() {
    int[][] result = getRow([], 1);
    int[][] expected = [];
    test:assertEquals(result, expected, msg = "Test case 4 failed");
}

@test:Config {}
function testGetRow5() {
    int[][] result = getRow([[1]], 2);
    int[][] expected = [];
    test:assertEquals(result, expected, msg = "Test case 5 failed");
}

@test:Config {}
function testGetRow6() {
    int[][] result = getRow([[], [1], [1, 2, 3]], 3);
    int[][] expected = [[2, 2]];
    test:assertEquals(result, expected, msg = "Test case 6 failed");
}