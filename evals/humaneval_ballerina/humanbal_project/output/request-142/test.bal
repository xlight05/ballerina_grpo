import ballerina/test;

@test:Config {}
function testSpecialFilter1() {
    int result = specialFilter([5, -2, 1, -5]);
    test:assertEquals(result, 0);
}

@test:Config {}
function testSpecialFilter2() {
    int result = specialFilter([15, -73, 14, -15]);
    test:assertEquals(result, 1);
}

@test:Config {}
function testSpecialFilter3() {
    int result = specialFilter([33, -2, -3, 45, 21, 109]);
    test:assertEquals(result, 2);
}

@test:Config {}
function testSpecialFilter4() {
    int result = specialFilter([43, -12, 93, 125, 121, 109]);
    test:assertEquals(result, 4);
}

@test:Config {}
function testSpecialFilter5() {
    int result = specialFilter([71, -2, -33, 75, 21, 19]);
    test:assertEquals(result, 3);
}

@test:Config {}
function testSpecialFilter6() {
    int result = specialFilter([1]);
    test:assertEquals(result, 0);
}

@test:Config {}
function testSpecialFilter7() {
    int result = specialFilter([]);
    test:assertEquals(result, 0);
}