import ballerina/test;

@test:Config { }
function testSortedListSum1() {
    string[] result = sortedListSum(["aa", "a", "aaa"]);
    test:assertEquals(result, ["aa"], msg = "Test case 1 failed");
}

@test:Config { }
function testSortedListSum2() {
    string[] result = sortedListSum(["school", "AI", "asdf", "b"]);
    test:assertEquals(result, ["AI", "asdf", "school"], msg = "Test case 2 failed");
}

@test:Config { }
function testSortedListSum3() {
    string[] result = sortedListSum(["d", "b", "c", "a"]);
    test:assertEquals(result, [], msg = "Test case 3 failed");
}

@test:Config { }
function testSortedListSum4() {
    string[] result = sortedListSum(["d", "dcba", "abcd", "a"]);
    test:assertEquals(result, ["abcd", "dcba"], msg = "Test case 4 failed");
}

@test:Config { }
function testSortedListSum5() {
    string[] result = sortedListSum(["AI", "ai", "au"]);
    test:assertEquals(result, ["AI", "ai", "au"], msg = "Test case 5 failed");
}

@test:Config { }
function testSortedListSum6() {
    string[] result = sortedListSum(["a", "b", "b", "c", "c", "a"]);
    test:assertEquals(result, [], msg = "Test case 6 failed");
}

@test:Config { }
function testSortedListSum7() {
    string[] result = sortedListSum(["aaaa", "bbbb", "dd", "cc"]);
    test:assertEquals(result, ["cc", "dd", "aaaa", "bbbb"], msg = "Test case 7 failed");
}