import ballerina/test;

@test:Config { }
function testHistogram1() {
    map<int> result = histogram("a b b a");
    map<int> expected = {"a": 2, "b": 2};
    test:assertEquals(result, expected, msg = "Failed for 'a b b a'");
}

@test:Config { }
function testHistogram2() {
    map<int> result = histogram("a b c a b");
    map<int> expected = {"a": 2, "b": 2};
    test:assertEquals(result, expected, msg = "Failed for 'a b c a b'");
}

@test:Config { }
function testHistogram3() {
    map<int> result = histogram("a b c d g");
    map<int> expected = {"a": 1, "b": 1, "c": 1, "d": 1, "g": 1};
    test:assertEquals(result, expected, msg = "Failed for 'a b c d g'");
}

@test:Config { }
function testHistogram4() {
    map<int> result = histogram("r t g");
    map<int> expected = {"r": 1, "t": 1, "g": 1};
    test:assertEquals(result, expected, msg = "Failed for 'r t g'");
}

@test:Config { }
function testHistogram5() {
    map<int> result = histogram("b b b b a");
    map<int> expected = {"b": 4};
    test:assertEquals(result, expected, msg = "Failed for 'b b b b a'");
}

@test:Config { }
function testHistogram6() {
    map<int> result = histogram("");
    map<int> expected = {};
    test:assertEquals(result, expected, msg = "Failed for empty string");
}

@test:Config { }
function testHistogram7() {
    map<int> result = histogram("a");
    map<int> expected = {"a": 1};
    test:assertEquals(result, expected, msg = "Failed for 'a'");
}