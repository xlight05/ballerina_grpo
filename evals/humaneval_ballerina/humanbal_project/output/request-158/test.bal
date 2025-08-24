import ballerina/test;

@test:Config { }
function testGenerateIntegers1() {
    int[] result = generateIntegers(2, 10);
    int[] expected = [2, 4, 6, 8];
    test:assertEquals(result, expected, msg = "Failed for generateIntegers(2, 10)");
}

@test:Config { }
function testGenerateIntegers2() {
    int[] result = generateIntegers(10, 2);
    int[] expected = [2, 4, 6, 8];
    test:assertEquals(result, expected, msg = "Failed for generateIntegers(10, 2)");
}

@test:Config { }
function testGenerateIntegers3() {
    int[] result = generateIntegers(132, 2);
    int[] expected = [2, 4, 6, 8];
    test:assertEquals(result, expected, msg = "Failed for generateIntegers(132, 2)");
}

@test:Config { }
function testGenerateIntegers4() {
    int[] result = generateIntegers(17, 89);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Failed for generateIntegers(17, 89)");
}