import ballerina/test;

@test:Config { }
function testStrangeSortList1() {
    int[] result = strangeSortList([1, 2, 3, 4]);
    int[] expected = [1, 4, 2, 3];
    test:assertEquals(result, expected, msg = "Failed for [1, 2, 3, 4]");
}

@test:Config { }
function testStrangeSortList2() {
    int[] result = strangeSortList([5, 6, 7, 8, 9]);
    int[] expected = [5, 9, 6, 8, 7];
    test:assertEquals(result, expected, msg = "Failed for [5, 6, 7, 8, 9]");
}

@test:Config { }
function testStrangeSortList3() {
    int[] result = strangeSortList([1, 2, 3, 4, 5]);
    int[] expected = [1, 5, 2, 4, 3];
    test:assertEquals(result, expected, msg = "Failed for [1, 2, 3, 4, 5]");
}

@test:Config { }
function testStrangeSortList4() {
    int[] result = strangeSortList([5, 6, 7, 8, 9, 1]);
    int[] expected = [1, 9, 5, 8, 6, 7];
    test:assertEquals(result, expected, msg = "Failed for [5, 6, 7, 8, 9, 1]");
}

@test:Config { }
function testStrangeSortList5() {
    int[] result = strangeSortList([5, 5, 5, 5]);
    int[] expected = [5, 5, 5, 5];
    test:assertEquals(result, expected, msg = "Failed for [5, 5, 5, 5]");
}

@test:Config { }
function testStrangeSortList6() {
    int[] result = strangeSortList([]);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Failed for []");
}

@test:Config { }
function testStrangeSortList7() {
    int[] result = strangeSortList([1, 2, 3, 4, 5, 6, 7, 8]);
    int[] expected = [1, 8, 2, 7, 3, 6, 4, 5];
    test:assertEquals(result, expected, msg = "Failed for [1, 2, 3, 4, 5, 6, 7, 8]");
}

@test:Config { }
function testStrangeSortList8() {
    int[] result = strangeSortList([0, 2, 2, 2, 5, 5, -5, -5]);
    int[] expected = [-5, 5, -5, 5, 0, 2, 2, 2];
    test:assertEquals(result, expected, msg = "Failed for [0, 2, 2, 2, 5, 5, -5, -5]");
}

@test:Config { }
function testStrangeSortList9() {
    int[] result = strangeSortList([111111]);
    int[] expected = [111111];
    test:assertEquals(result, expected, msg = "Failed for [111111]");
}