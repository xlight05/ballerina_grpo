import ballerina/test;

@test:Config { }
function testFilterBySubstringEmpty() {
    string[] result = filterBySubstring([], "john");
    string[] expected = [];
    test:assertEquals(result, expected, msg = "Empty array test failed");
}

@test:Config { }
function testFilterBySubstringXxx() {
    string[] result = filterBySubstring(["xxx", "asd", "xxy", "john doe", "xxxAAA", "xxx"], "xxx");
    string[] expected = ["xxx", "xxxAAA", "xxx"];
    test:assertEquals(result, expected, msg = "Filter by 'xxx' test failed");
}

@test:Config { }
function testFilterBySubstringXx() {
    string[] result = filterBySubstring(["xxx", "asd", "aaaxxy", "john doe", "xxxAAA", "xxx"], "xx");
    string[] expected = ["xxx", "aaaxxy", "xxxAAA", "xxx"];
    test:assertEquals(result, expected, msg = "Filter by 'xx' test failed");
}

@test:Config { }
function testFilterBySubstringRun() {
    string[] result = filterBySubstring(["grunt", "trumpet", "prune", "gruesome"], "run");
    string[] expected = ["grunt", "prune"];
    test:assertEquals(result, expected, msg = "Filter by 'run' test failed");
}