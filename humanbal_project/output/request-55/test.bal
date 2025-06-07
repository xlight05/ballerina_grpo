import ballerina/test;

@test:Config { }
function testCommon1() {
    int[] result = common([1, 4, 3, 34, 653, 2, 5], [5, 7, 1, 5, 9, 653, 121]);
    test:assertEquals(result, [1, 5, 653], msg = "Common elements test 1 failed");
}

@test:Config { }
function testCommon2() {
    int[] result = common([5, 3, 2, 8], [3, 2]);
    test:assertEquals(result, [2, 3], msg = "Common elements test 2 failed");
}

@test:Config { }
function testCommon3() {
    int[] result = common([4, 3, 2, 8], [3, 2, 4]);
    test:assertEquals(result, [2, 3, 4], msg = "Common elements test 3 failed");
}

@test:Config { }
function testCommon4() {
    int[] result = common([4, 3, 2, 8], []);
    test:assertEquals(result, [], msg = "Common elements test 4 failed");
}