import ballerina/test;

@test:Config { }
function testAddElements1() {
    int result = addElements([1, -2, -3, 41, 57, 76, 87, 88, 99], 3);
    test:assertEquals(result, -4, msg = "Test case 1 failed");
}

@test:Config { }
function testAddElements2() {
    int result = addElements([111, 121, 3, 4000, 5, 6], 2);
    test:assertEquals(result, 0, msg = "Test case 2 failed");
}

@test:Config { }
function testAddElements3() {
    int result = addElements([11, 21, 3, 90, 5, 6, 7, 8, 9], 4);
    test:assertEquals(result, 125, msg = "Test case 3 failed");
}

@test:Config { }
function testAddElements4() {
    int result = addElements([111, 21, 3, 4000, 5, 6, 7, 8, 9], 4);
    test:assertEquals(result, 24, msg = "Test case 4 failed");
}

@test:Config { }
function testAddElements5() {
    int result = addElements([1], 1);
    test:assertEquals(result, 1, msg = "Test case 5 failed");
}