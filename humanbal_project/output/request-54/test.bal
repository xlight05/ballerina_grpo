import ballerina/test;

@test:Config { }
function testMonotonic1() {
    test:assertEquals(monotonic([1, 2, 4, 10]), true, msg = "Test case 1 failed");
}

@test:Config { }
function testMonotonic2() {
    test:assertEquals(monotonic([1, 2, 4, 20]), true, msg = "Test case 2 failed");
}

@test:Config { }
function testMonotonic3() {
    test:assertEquals(monotonic([1, 20, 4, 10]), false, msg = "Test case 3 failed");
}

@test:Config { }
function testMonotonic4() {
    test:assertEquals(monotonic([4, 1, 0, -10]), true, msg = "Test case 4 failed");
}

@test:Config { }
function testMonotonic5() {
    test:assertEquals(monotonic([4, 1, 1, 0]), true, msg = "Test case 5 failed");
}

@test:Config { }
function testMonotonic6() {
    test:assertEquals(monotonic([1, 2, 3, 2, 5, 60]), false, msg = "Test case 6 failed");
}

@test:Config { }
function testMonotonic7() {
    test:assertEquals(monotonic([1, 2, 3, 4, 5, 60]), true, msg = "Test case 7 failed");
}

@test:Config { }
function testMonotonic8() {
    test:assertEquals(monotonic([9, 9, 9, 9]), true, msg = "Test case 8 failed");
}