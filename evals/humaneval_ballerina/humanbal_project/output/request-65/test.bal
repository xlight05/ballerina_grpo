import ballerina/test;

@test:Config { }
function testPluck1() {
    int[] result = pluck([4, 2, 3]);
    int[] expected = [2, 1];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config { }
function testPluck2() {
    int[] result = pluck([1, 2, 3]);
    int[] expected = [2, 1];
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config { }
function testPluck3() {
    int[] result = pluck([]);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}

@test:Config { }
function testPluck4() {
    int[] result = pluck([5, 0, 3, 0, 4, 2]);
    int[] expected = [0, 1];
    test:assertEquals(result, expected, msg = "Test case 4 failed");
}

@test:Config { }
function testPluck5() {
    int[] result = pluck([1, 2, 3, 0, 5, 3]);
    int[] expected = [0, 3];
    test:assertEquals(result, expected, msg = "Test case 5 failed");
}

@test:Config { }
function testPluck6() {
    int[] result = pluck([5, 4, 8, 4, 8]);
    int[] expected = [4, 1];
    test:assertEquals(result, expected, msg = "Test case 6 failed");
}

@test:Config { }
function testPluck7() {
    int[] result = pluck([7, 6, 7, 1]);
    int[] expected = [6, 1];
    test:assertEquals(result, expected, msg = "Test case 7 failed");
}

@test:Config { }
function testPluck8() {
    int[] result = pluck([7, 9, 7, 1]);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Test case 8 failed");
}