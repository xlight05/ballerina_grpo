import ballerina/test;

@test:Config { }
function testSumProductEmpty() {
    [int, int] result = sumProduct([]);
    test:assertEquals(result, [0, 1], msg = "Empty array should return [0, 1]");
}

@test:Config { }
function testSumProductOnes() {
    [int, int] result = sumProduct([1, 1, 1]);
    test:assertEquals(result, [3, 1], msg = "Array [1, 1, 1] should return [3, 1]");
}

@test:Config { }
function testSumProductWithZero() {
    [int, int] result = sumProduct([100, 0]);
    test:assertEquals(result, [100, 0], msg = "Array [100, 0] should return [100, 0]");
}

@test:Config { }
function testSumProductMultiple() {
    [int, int] result = sumProduct([3, 5, 7]);
    test:assertEquals(result, [15, 105], msg = "Array [3, 5, 7] should return [15, 105]");
}

@test:Config { }
function testSumProductSingle() {
    [int, int] result = sumProduct([10]);
    test:assertEquals(result, [10, 10], msg = "Array [10] should return [10, 10]");
}