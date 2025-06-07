import ballerina/test;

@test:Config { }
function testExchange1() {
    string result = exchange([1, 2, 3, 4], [1, 2, 3, 4]);
    test:assertEquals(result, "YES", msg = "Test case 1 failed");
}

@test:Config { }
function testExchange2() {
    string result = exchange([1, 2, 3, 4], [1, 5, 3, 4]);
    test:assertEquals(result, "NO", msg = "Test case 2 failed");
}

@test:Config { }
function testExchange3() {
    string result = exchange([1, 2, 3, 4], [2, 1, 4, 3]);
    test:assertEquals(result, "YES", msg = "Test case 3 failed");
}

@test:Config { }
function testExchange4() {
    string result = exchange([5, 7, 3], [2, 6, 4]);
    test:assertEquals(result, "YES", msg = "Test case 4 failed");
}

@test:Config { }
function testExchange5() {
    string result = exchange([5, 7, 3], [2, 6, 3]);
    test:assertEquals(result, "NO", msg = "Test case 5 failed");
}

@test:Config { }
function testExchange6() {
    string result = exchange([3, 2, 6, 1, 8, 9], [3, 5, 5, 1, 1, 1]);
    test:assertEquals(result, "NO", msg = "Test case 6 failed");
}

@test:Config { }
function testExchange7() {
    string result = exchange([100, 200], [200, 200]);
    test:assertEquals(result, "YES", msg = "Test case 7 failed");
}