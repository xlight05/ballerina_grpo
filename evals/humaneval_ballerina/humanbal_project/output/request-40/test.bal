import ballerina/test;

@test:Config { }
function testIncrListEmpty() {
    int[] result = incrList([]);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Empty array test failed");
}

@test:Config { }
function testIncrListBasic() {
    int[] result = incrList([3, 2, 1]);
    int[] expected = [4, 3, 2];
    test:assertEquals(result, expected, msg = "Basic increment test failed");
}

@test:Config { }
function testIncrListLarge() {
    int[] result = incrList([5, 2, 5, 2, 3, 3, 9, 0, 123]);
    int[] expected = [6, 3, 6, 3, 4, 4, 10, 1, 124];
    test:assertEquals(result, expected, msg = "Large array increment test failed");
}