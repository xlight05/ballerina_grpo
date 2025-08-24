import ballerina/test;

@test:Config { }
function testCanArrange1() {
    int result = canArrange([1, 2, 4, 3, 5]);
    test:assertEquals(result, 3, msg = "Failed for [1, 2, 4, 3, 5]");
}

@test:Config { }
function testCanArrange2() {
    int result = canArrange([1, 2, 4, 5]);
    test:assertEquals(result, -1, msg = "Failed for [1, 2, 4, 5]");
}

@test:Config { }
function testCanArrange3() {
    int result = canArrange([1, 4, 2, 5, 6, 7, 8, 9, 10]);
    test:assertEquals(result, 2, msg = "Failed for [1, 4, 2, 5, 6, 7, 8, 9, 10]");
}

@test:Config { }
function testCanArrange4() {
    int result = canArrange([4, 8, 5, 7, 3]);
    test:assertEquals(result, 4, msg = "Failed for [4, 8, 5, 7, 3]");
}

@test:Config { }
function testCanArrange5() {
    int result = canArrange([]);
    test:assertEquals(result, -1, msg = "Failed for empty array");
}