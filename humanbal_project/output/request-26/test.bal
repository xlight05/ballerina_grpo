import ballerina/test;

@test:Config { }
function testRemoveDuplicatesEmpty() {
    int[] result = removeDuplicates([]);
    test:assertEquals(result, [], msg = "Empty array test failed");
}

@test:Config { }
function testRemoveDuplicatesNoDuplicates() {
    int[] result = removeDuplicates([1, 2, 3, 4]);
    test:assertEquals(result, [1, 2, 3, 4], msg = "No duplicates test failed");
}

@test:Config { }
function testRemoveDuplicatesWithDuplicates() {
    int[] result = removeDuplicates([1, 2, 3, 2, 4, 3, 5]);
    test:assertEquals(result, [1, 4, 5], msg = "With duplicates test failed");
}