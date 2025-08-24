import ballerina/test;

@test:Config {}
function testDerivative1() {
    int[] result = derivative([3, 1, 2, 4, 5]);
    int[] expected = [1, 4, 12, 20];
    test:assertEquals(result, expected, msg = "Derivative calculation failed for [3, 1, 2, 4, 5]");
}

@test:Config {}
function testDerivative2() {
    int[] result = derivative([1, 2, 3]);
    int[] expected = [2, 6];
    test:assertEquals(result, expected, msg = "Derivative calculation failed for [1, 2, 3]");
}

@test:Config {}
function testDerivative3() {
    int[] result = derivative([3, 2, 1]);
    int[] expected = [2, 2];
    test:assertEquals(result, expected, msg = "Derivative calculation failed for [3, 2, 1]");
}

@test:Config {}
function testDerivative4() {
    int[] result = derivative([3, 2, 1, 0, 4]);
    int[] expected = [2, 2, 0, 16];
    test:assertEquals(result, expected, msg = "Derivative calculation failed for [3, 2, 1, 0, 4]");
}

@test:Config {}
function testDerivative5() {
    int[] result = derivative([1]);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Derivative calculation failed for [1]");
}