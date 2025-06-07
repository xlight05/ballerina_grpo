import ballerina/test;

@test:Config { }
function testDoubleTheDifferenceEmpty() {
    int result = doubleTheDifference([]);
    test:assertEquals(result, 0, msg = "Empty array should return 0");
}

@test:Config { }
function testDoubleTheDifferenceBasic() {
    int result = doubleTheDifference([5.0, 4.0]);
    test:assertEquals(result, 25, msg = "Should return 25 for [5.0, 4.0]");
}

@test:Config { }
function testDoubleTheDifferenceDecimals() {
    int result = doubleTheDifference([0.1, 0.2, 0.3]);
    test:assertEquals(result, 0, msg = "Non-integers should be ignored");
}

@test:Config { }
function testDoubleTheDifferenceNegatives() {
    int result = doubleTheDifference([-10.0, -20.0, -30.0]);
    test:assertEquals(result, 0, msg = "Negative numbers should be ignored");
}

@test:Config { }
function testDoubleTheDifferenceMixed1() {
    int result = doubleTheDifference([-1.0, -2.0, 8.0]);
    test:assertEquals(result, 0, msg = "Should ignore negatives and even numbers");
}

@test:Config { }
function testDoubleTheDifferenceMixed2() {
    int result = doubleTheDifference([0.2, 3.0, 5.0]);
    test:assertEquals(result, 34, msg = "Should return 34 for [0.2, 3.0, 5.0]");
}

@test:Config { }
function testDoubleTheDifferenceLarge() {
    int result = doubleTheDifference([-9.0, -7.0, -5.0, -3.0, -1.0, 1.0, 3.0, 5.0, 7.0, 9.0]);
    test:assertEquals(result, 165, msg = "Should return 165 for the given array");
}