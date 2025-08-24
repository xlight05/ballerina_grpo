import ballerina/test;

@test:Config { }
function testGetPositive1() {
    int[] result = getPositive([-1, -2, 4, 5, 6]);
    int[] expected = [4, 5, 6];
    test:assertEquals(result, expected, msg = "Failed for [-1, -2, 4, 5, 6]");
}

@test:Config { }
function testGetPositive2() {
    int[] result = getPositive([5, 3, -5, 2, 3, 3, 9, 0, 123, 1, -10]);
    int[] expected = [5, 3, 2, 3, 3, 9, 123, 1];
    test:assertEquals(result, expected, msg = "Failed for [5, 3, -5, 2, 3, 3, 9, 0, 123, 1, -10]");
}

@test:Config { }
function testGetPositive3() {
    int[] result = getPositive([-1, -2]);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Failed for [-1, -2]");
}

@test:Config { }
function testGetPositive4() {
    int[] result = getPositive([]);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Failed for empty array");
}