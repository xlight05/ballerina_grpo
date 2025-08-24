import ballerina/test;

@test:Config { }
function testIntersection1() {
    string result = intersection([1, 2], [2, 3]);
    test:assertEquals(result, "NO", msg = "Test case 1 failed");
}

@test:Config { }
function testIntersection2() {
    string result = intersection([-1, 1], [0, 4]);
    test:assertEquals(result, "NO", msg = "Test case 2 failed");
}

@test:Config { }
function testIntersection3() {
    string result = intersection([-3, -1], [-5, 5]);
    test:assertEquals(result, "YES", msg = "Test case 3 failed");
}

@test:Config { }
function testIntersection4() {
    string result = intersection([-2, 2], [-4, 0]);
    test:assertEquals(result, "YES", msg = "Test case 4 failed");
}

@test:Config { }
function testIntersection5() {
    string result = intersection([-11, 2], [-1, -1]);
    test:assertEquals(result, "NO", msg = "Test case 5 failed");
}

@test:Config { }
function testIntersection6() {
    string result = intersection([1, 2], [3, 5]);
    test:assertEquals(result, "NO", msg = "Test case 6 failed");
}

@test:Config { }
function testIntersection7() {
    string result = intersection([1, 2], [1, 2]);
    test:assertEquals(result, "NO", msg = "Test case 7 failed");
}

@test:Config { }
function testIntersection8() {
    string result = intersection([-2, -2], [-3, -2]);
    test:assertEquals(result, "NO", msg = "Test case 8 failed");
}