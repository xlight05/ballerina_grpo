import ballerina/test;

@test:Config { }
function testMinPath1() {
    int[][] grid = [[1, 2, 3], [4, 5, 6], [7, 8, 9]];
    int[] result = minPath(grid, 3);
    int[] expected = [1, 2, 1];
    test:assertEquals(result, expected);
}

@test:Config { }
function testMinPath2() {
    int[][] grid = [[5, 9, 3], [4, 1, 6], [7, 8, 2]];
    int[] result = minPath(grid, 1);
    int[] expected = [1];
    test:assertEquals(result, expected);
}

@test:Config { }
function testMinPath3() {
    int[][] grid = [[1, 2, 3, 4], [5, 6, 7, 8], [9, 10, 11, 12], [13, 14, 15, 16]];
    int[] result = minPath(grid, 4);
    int[] expected = [1, 2, 1, 2];
    test:assertEquals(result, expected);
}

@test:Config { }
function testMinPath4() {
    int[][] grid = [[6, 4, 13, 10], [5, 7, 12, 1], [3, 16, 11, 15], [8, 14, 9, 2]];
    int[] result = minPath(grid, 7);
    int[] expected = [1, 10, 1, 10, 1, 10, 1];
    test:assertEquals(result, expected);
}

@test:Config { }
function testMinPath5() {
    int[][] grid = [[8, 14, 9, 2], [6, 4, 13, 15], [5, 7, 1, 12], [3, 10, 11, 16]];
    int[] result = minPath(grid, 5);
    int[] expected = [1, 7, 1, 7, 1];
    test:assertEquals(result, expected);
}

@test:Config { }
function testMinPath6() {
    int[][] grid = [[11, 8, 7, 2], [5, 16, 14, 4], [9, 3, 15, 6], [12, 13, 10, 1]];
    int[] result = minPath(grid, 9);
    int[] expected = [1, 6, 1, 6, 1, 6, 1, 6, 1];
    test:assertEquals(result, expected);
}

@test:Config { }
function testMinPath7() {
    int[][] grid = [[12, 13, 10, 1], [9, 3, 15, 6], [5, 16, 14, 4], [11, 8, 7, 2]];
    int[] result = minPath(grid, 12);
    int[] expected = [1, 6, 1, 6, 1, 6, 1, 6, 1, 6, 1, 6];
    test:assertEquals(result, expected);
}

@test:Config { }
function testMinPath8() {
    int[][] grid = [[2, 7, 4], [3, 1, 5], [6, 8, 9]];
    int[] result = minPath(grid, 8);
    int[] expected = [1, 3, 1, 3, 1, 3, 1, 3];
    test:assertEquals(result, expected);
}

@test:Config { }
function testMinPath9() {
    int[][] grid = [[6, 1, 5], [3, 8, 9], [2, 7, 4]];
    int[] result = minPath(grid, 8);
    int[] expected = [1, 5, 1, 5, 1, 5, 1, 5];
    test:assertEquals(result, expected);
}

@test:Config { }
function testMinPath10() {
    int[][] grid = [[1, 2], [3, 4]];
    int[] result = minPath(grid, 10);
    int[] expected = [1, 2, 1, 2, 1, 2, 1, 2, 1, 2];
    test:assertEquals(result, expected);
}

@test:Config { }
function testMinPath11() {
    int[][] grid = [[1, 3], [3, 2]];
    int[] result = minPath(grid, 10);
    int[] expected = [1, 3, 1, 3, 1, 3, 1, 3, 1, 3];
    test:assertEquals(result, expected);
}