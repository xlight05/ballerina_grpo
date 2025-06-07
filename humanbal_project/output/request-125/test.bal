import ballerina/test;

@test:Config { }
function testProdSigns1() {
    int? result = prodSigns([1, 2, 2, -4]);
    test:assertEquals(result, -9, msg = "Failed for [1, 2, 2, -4]");
}

@test:Config { }
function testProdSigns2() {
    int? result = prodSigns([0, 1]);
    test:assertEquals(result, 0, msg = "Failed for [0, 1]");
}

@test:Config { }
function testProdSigns3() {
    int? result = prodSigns([1, 1, 1, 2, 3, -1, 1]);
    test:assertEquals(result, -10, msg = "Failed for [1, 1, 1, 2, 3, -1, 1]");
}

@test:Config { }
function testProdSigns4() {
    int? result = prodSigns([]);
    test:assertEquals(result, (), msg = "Failed for empty array");
}

@test:Config { }
function testProdSigns5() {
    int? result = prodSigns([2, 4, 1, 2, -1, -1, 9]);
    test:assertEquals(result, 20, msg = "Failed for [2, 4, 1, 2, -1, -1, 9]");
}

@test:Config { }
function testProdSigns6() {
    int? result = prodSigns([-1, 1, -1, 1]);
    test:assertEquals(result, 4, msg = "Failed for [-1, 1, -1, 1]");
}

@test:Config { }
function testProdSigns7() {
    int? result = prodSigns([-1, 1, 1, 1]);
    test:assertEquals(result, -4, msg = "Failed for [-1, 1, 1, 1]");
}

@test:Config { }
function testProdSigns8() {
    int? result = prodSigns([-1, 1, 1, 0]);
    test:assertEquals(result, 0, msg = "Failed for [-1, 1, 1, 0]");
}