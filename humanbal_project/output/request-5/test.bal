import ballerina/test;

@test:Config { }
function testIntersperseEmpty() {
    int[] result = intersperseNumbers([], 7);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Empty array test failed");
}

@test:Config { }
function testIntersperseMultiple() {
    int[] result = intersperseNumbers([5, 6, 3, 2], 8);
    int[] expected = [5, 8, 6, 8, 3, 8, 2];
    test:assertEquals(result, expected, msg = "Multiple elements test failed");
}

@test:Config { }
function testIntersperseRepeated() {
    int[] result = intersperseNumbers([2, 2, 2], 2);
    int[] expected = [2, 2, 2, 2, 2];
    test:assertEquals(result, expected, msg = "Repeated elements test failed");
}