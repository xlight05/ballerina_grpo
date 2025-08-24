import ballerina/test;

@test:Config { }
function testSortArray1() {
    int[] result = sortArray([1, 5, 2, 3, 4]);
    int[] expected = [1, 2, 4, 3, 5];
    test:assertEquals(result, expected, msg = "Failed for [1, 5, 2, 3, 4]");
}

@test:Config { }
function testSortArray2() {
    int[] result = sortArray([-2, -3, -4, -5, -6]);
    int[] expected = [-4, -2, -6, -5, -3];
    test:assertEquals(result, expected, msg = "Failed for [-2, -3, -4, -5, -6]");
}

@test:Config { }
function testSortArray3() {
    int[] result = sortArray([1, 0, 2, 3, 4]);
    int[] expected = [0, 1, 2, 4, 3];
    test:assertEquals(result, expected, msg = "Failed for [1, 0, 2, 3, 4]");
}

@test:Config { }
function testSortArrayEmpty() {
    int[] result = sortArray([]);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Failed for empty array");
}

@test:Config { }
function testSortArray4() {
    int[] result = sortArray([2, 5, 77, 4, 5, 3, 5, 7, 2, 3, 4]);
    int[] expected = [2, 2, 4, 4, 3, 3, 5, 5, 5, 7, 77];
    test:assertEquals(result, expected, msg = "Failed for [2, 5, 77, 4, 5, 3, 5, 7, 2, 3, 4]");
}

@test:Config { }
function testSortArray5() {
    int[] result = sortArray([3, 6, 44, 12, 32, 5]);
    int[] expected = [32, 3, 5, 6, 12, 44];
    test:assertEquals(result, expected, msg = "Failed for [3, 6, 44, 12, 32, 5]");
}

@test:Config { }
function testSortArray6() {
    int[] result = sortArray([2, 4, 8, 16, 32]);
    int[] expected = [2, 4, 8, 16, 32];
    test:assertEquals(result, expected, msg = "Failed for [2, 4, 8, 16, 32]");
}

@test:Config { }
function testSortArray7() {
    int[] result = sortArray([2, 4, 8, 16, 32]);
    int[] expected = [2, 4, 8, 16, 32];
    test:assertEquals(result, expected, msg = "Failed for [2, 4, 8, 16, 32] second test");
}