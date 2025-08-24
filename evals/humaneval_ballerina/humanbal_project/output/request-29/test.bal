import ballerina/test;

@test:Config { }
function testFilterByPrefix() {
    test:assertEquals(filterByPrefix([], "john"), [], msg = "Empty array test failed");
    test:assertEquals(filterByPrefix(["xxx", "asd", "xxy", "john doe", "xxxAAA", "xxx"], "xxx"), ["xxx", "xxxAAA", "xxx"], msg = "Filter by prefix test failed");
}