import ballerina/test;

@test:Config { }
function testSortArrayEmpty() {
    int[] result = sortArray([]);
    test:assertEquals(result, [], msg = "Empty array test failed");
}

@test:Config { }
function testSortArraySingle() {
    int[] result = sortArray([5]);
    test:assertEquals(result, [5], msg = "Single element array test failed");
}

@test:Config { }
function testSortArrayAscending() {
    int[] result = sortArray([2, 4, 3, 0, 1, 5]);
    test:assertEquals(result, [0, 1, 2, 3, 4, 5], msg = "Ascending sort test failed");
}

@test:Config { }
function testSortArrayDescending() {
    int[] result = sortArray([2, 4, 3, 0, 1, 5, 6]);
    test:assertEquals(result, [6, 5, 4, 3, 2, 1, 0], msg = "Descending sort test failed");
}

@test:Config { }
function testSortArrayTwoElements() {
    int[] result = sortArray([2, 1]);
    test:assertEquals(result, [1, 2], msg = "Two elements test failed");
}

@test:Config { }
function testSortArrayAscending2() {
    int[] result = sortArray([15, 42, 87, 32, 11, 0]);
    test:assertEquals(result, [0, 11, 15, 32, 42, 87], msg = "Ascending sort test 2 failed");
}

@test:Config { }
function testSortArrayDescending2() {
    int[] result = sortArray([21, 14, 23, 11]);
    test:assertEquals(result, [23, 21, 14, 11], msg = "Descending sort test 2 failed");
}