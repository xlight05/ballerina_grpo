import ballerina/test;

@test:Config { }
function testTotalMatch1() {
    string[] result = totalMatch([], []);
    test:assertEquals(result, [], msg = "Empty arrays test failed");
}

@test:Config { }
function testTotalMatch2() {
    string[] result = totalMatch(["hi", "admin"], ["hi", "hi"]);
    test:assertEquals(result, ["hi", "hi"], msg = "Second array shorter test failed");
}

@test:Config { }
function testTotalMatch3() {
    string[] result = totalMatch(["hi", "admin"], ["hi", "hi", "admin", "project"]);
    test:assertEquals(result, ["hi", "admin"], msg = "First array shorter test failed");
}

@test:Config { }
function testTotalMatch4() {
    string[] result = totalMatch(["4"], ["1", "2", "3", "4", "5"]);
    test:assertEquals(result, ["4"], msg = "Single element vs multiple elements test failed");
}

@test:Config { }
function testTotalMatch5() {
    string[] result = totalMatch(["hi", "admin"], ["hI", "Hi"]);
    test:assertEquals(result, ["hI", "Hi"], msg = "Case sensitive comparison test failed");
}

@test:Config { }
function testTotalMatch6() {
    string[] result = totalMatch(["hi", "admin"], ["hI", "hi", "hi"]);
    test:assertEquals(result, ["hI", "hi", "hi"], msg = "Second array shorter with repetition test failed");
}

@test:Config { }
function testTotalMatch7() {
    string[] result = totalMatch(["hi", "admin"], ["hI", "hi", "hii"]);
    test:assertEquals(result, ["hi", "admin"], msg = "First array shorter with extra character test failed");
}

@test:Config { }
function testTotalMatch8() {
    string[] result = totalMatch([], ["this"]);
    test:assertEquals(result, [], msg = "Empty first array test failed");
}

@test:Config { }
function testTotalMatch9() {
    string[] result = totalMatch(["this"], []);
    test:assertEquals(result, [], msg = "Empty second array test failed");
}