import ballerina/test;

@test:Config { }
function testFilterIntegersEmpty() {
    int[] result = filterIntegers([]);
    test:assertEquals(result, [], msg = "Empty array should return empty array");
}

@test:Config { }
function testFilterIntegersMixed() {
    int[] result = filterIntegers([4, {}, [], 23.2, 9, "adasd"]);
    test:assertEquals(result, [4, 9], msg = "Should filter only integers from mixed array");
}

@test:Config { }
function testFilterIntegersWithDuplicates() {
    int[] result = filterIntegers([3, "c", 3, 3, "a", "b"]);
    test:assertEquals(result, [3, 3, 3], msg = "Should preserve duplicate integers");
}