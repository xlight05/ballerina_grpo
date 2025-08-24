import ballerina/test;

@test:Config { }
function testUnique() {
    int[] result = unique([5, 3, 5, 2, 3, 3, 9, 0, 123]);
    int[] expected = [0, 2, 3, 5, 9, 123];
    test:assertEquals(result, expected, msg = "Unique function failed");
}