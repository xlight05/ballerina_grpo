import ballerina/test;

@test:Config { }
function testDoAlgebra1() {
    int result = doAlgebra(["**", "*", "+"], [2, 3, 4, 5]);
    test:assertEquals(result, 37, msg = "Test case 1 failed");
}

@test:Config { }
function testDoAlgebra2() {
    int result = doAlgebra(["+", "*", "-"], [2, 3, 4, 5]);
    test:assertEquals(result, 9, msg = "Test case 2 failed");
}

@test:Config { }
function testDoAlgebra3() {
    int result = doAlgebra(["//", "*"], [7, 3, 4]);
    test:assertEquals(result, 8, msg = "Test case 3 failed");
}