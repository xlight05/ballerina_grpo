import ballerina/test;

@test:Config { }
function testSmallestChange1() {
    int result = smallestChange([1, 2, 3, 5, 4, 7, 9, 6]);
    test:assertEquals(result, 4, msg = "Expected 4 changes for [1, 2, 3, 5, 4, 7, 9, 6]");
}

@test:Config { }
function testSmallestChange2() {
    int result = smallestChange([1, 2, 3, 4, 3, 2, 2]);
    test:assertEquals(result, 1, msg = "Expected 1 change for [1, 2, 3, 4, 3, 2, 2]");
}

@test:Config { }
function testSmallestChange3() {
    int result = smallestChange([1, 4, 2]);
    test:assertEquals(result, 1, msg = "Expected 1 change for [1, 4, 2]");
}

@test:Config { }
function testSmallestChange4() {
    int result = smallestChange([1, 4, 4, 2]);
    test:assertEquals(result, 1, msg = "Expected 1 change for [1, 4, 4, 2]");
}

@test:Config { }
function testSmallestChange5() {
    int result = smallestChange([1, 2, 3, 2, 1]);
    test:assertEquals(result, 0, msg = "Expected 0 changes for [1, 2, 3, 2, 1]");
}

@test:Config { }
function testSmallestChange6() {
    int result = smallestChange([3, 1, 1, 3]);
    test:assertEquals(result, 0, msg = "Expected 0 changes for [3, 1, 1, 3]");
}

@test:Config { }
function testSmallestChange7() {
    int result = smallestChange([1]);
    test:assertEquals(result, 0, msg = "Expected 0 changes for [1]");
}

@test:Config { }
function testSmallestChange8() {
    int result = smallestChange([0, 1]);
    test:assertEquals(result, 1, msg = "Expected 1 change for [0, 1]");
}