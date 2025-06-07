import ballerina/test;

@test:Config { }
function testGetOddCollatz1() {
    int[] result = getOddCollatz(14);
    int[] expected = [1, 5, 7, 11, 13, 17];
    test:assertEquals(result, expected, msg = "Failed for input 14");
}

@test:Config { }
function testGetOddCollatz2() {
    int[] result = getOddCollatz(5);
    int[] expected = [1, 5];
    test:assertEquals(result, expected, msg = "Failed for input 5");
}

@test:Config { }
function testGetOddCollatz3() {
    int[] result = getOddCollatz(12);
    int[] expected = [1, 3, 5];
    test:assertEquals(result, expected, msg = "Failed for input 12");
}

@test:Config { }
function testGetOddCollatz4() {
    int[] result = getOddCollatz(1);
    int[] expected = [1];
    test:assertEquals(result, expected, msg = "Failed for input 1");
}