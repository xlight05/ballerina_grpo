import ballerina/test;

@test:Config { }
function testTri() {
    test:assertEquals(tri(3), [1, 3, 2, 8], msg = "tri(3) failed");
    test:assertEquals(tri(4), [1, 3, 2, 8, 3], msg = "tri(4) failed");
    test:assertEquals(tri(5), [1, 3, 2, 8, 3, 15], msg = "tri(5) failed");
    test:assertEquals(tri(6), [1, 3, 2, 8, 3, 15, 4], msg = "tri(6) failed");
    test:assertEquals(tri(7), [1, 3, 2, 8, 3, 15, 4, 24], msg = "tri(7) failed");
    test:assertEquals(tri(8), [1, 3, 2, 8, 3, 15, 4, 24, 5], msg = "tri(8) failed");
    test:assertEquals(tri(9), [1, 3, 2, 8, 3, 15, 4, 24, 5, 35], msg = "tri(9) failed");
    test:assertEquals(tri(20), [1, 3, 2, 8, 3, 15, 4, 24, 5, 35, 6, 48, 7, 63, 8, 80, 9, 99, 10, 120, 11], msg = "tri(20) failed");
    test:assertEquals(tri(0), [1], msg = "tri(0) failed");
    test:assertEquals(tri(1), [1, 3], msg = "tri(1) failed");
}