import ballerina/test;

@test:Config { }
function testCompare1() {
    int[] result = compare([1, 2, 3, 4, 5, 1], [1, 2, 3, 4, 2, -2]);
    test:assertEquals(result, [0, 0, 0, 0, 3, 3], msg = "Test case 1 failed");
}

@test:Config { }
function testCompare2() {
    int[] result = compare([0, 0, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0]);
    test:assertEquals(result, [0, 0, 0, 0, 0, 0], msg = "Test case 2 failed");
}

@test:Config { }
function testCompare3() {
    int[] result = compare([1, 2, 3], [-1, -2, -3]);
    test:assertEquals(result, [2, 4, 6], msg = "Test case 3 failed");
}

@test:Config { }
function testCompare4() {
    int[] result = compare([1, 2, 3, 5], [-1, 2, 3, 4]);
    test:assertEquals(result, [2, 0, 0, 1], msg = "Test case 4 failed");
}