import ballerina/test;

@test:Config { }
function testAddEvenAtOddIndices1() {
    int result = addEvenAtOddIndices([4, 88]);
    test:assertEquals(result, 88, msg = "Test case 1 failed");
}

@test:Config { }
function testAddEvenAtOddIndices2() {
    int result = addEvenAtOddIndices([4, 5, 6, 7, 2, 122]);
    test:assertEquals(result, 122, msg = "Test case 2 failed");
}

@test:Config { }
function testAddEvenAtOddIndices3() {
    int result = addEvenAtOddIndices([4, 0, 6, 7]);
    test:assertEquals(result, 0, msg = "Test case 3 failed");
}

@test:Config { }
function testAddEvenAtOddIndices4() {
    int result = addEvenAtOddIndices([4, 4, 6, 8]);
    test:assertEquals(result, 12, msg = "Test case 4 failed");
}