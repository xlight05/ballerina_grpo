import ballerina/test;

@test:Config { }
function testTriangleArea1() {
    float result = triangleArea(3, 4, 5);
    test:assertEquals(result, 6.0, msg = "Triangle area calculation failed");
}

@test:Config { }
function testTriangleArea2() {
    float result = triangleArea(1, 2, 10);
    test:assertEquals(result, -1.0, msg = "Invalid triangle check failed");
}

@test:Config { }
function testTriangleArea3() {
    float result = triangleArea(4, 8, 5);
    test:assertEquals(result, 8.18, msg = "Triangle area calculation failed");
}

@test:Config { }
function testTriangleArea4() {
    float result = triangleArea(2, 2, 2);
    test:assertEquals(result, 1.73, msg = "Triangle area calculation failed");
}

@test:Config { }
function testTriangleArea5() {
    float result = triangleArea(1, 2, 3);
    test:assertEquals(result, -1.0, msg = "Invalid triangle check failed");
}

@test:Config { }
function testTriangleArea6() {
    float result = triangleArea(10, 5, 7);
    test:assertEquals(result, 16.25, msg = "Triangle area calculation failed");
}

@test:Config { }
function testTriangleArea7() {
    float result = triangleArea(2, 6, 3);
    test:assertEquals(result, -1.0, msg = "Invalid triangle check failed");
}

@test:Config { }
function testTriangleArea8() {
    float result = triangleArea(1, 1, 1);
    test:assertEquals(result, 0.43, msg = "Triangle area calculation failed");
}

@test:Config { }
function testTriangleArea9() {
    float result = triangleArea(2, 2, 10);
    test:assertEquals(result, -1.0, msg = "Invalid triangle check failed");
}