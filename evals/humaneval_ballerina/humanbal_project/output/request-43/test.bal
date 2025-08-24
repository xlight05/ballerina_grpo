import ballerina/test;

@test:Config { }
function testTriangleArea() {
    test:assertEquals(triangleArea(5, 3), 7.5, msg = "Triangle area calculation failed");
}

@test:Config { }
function testTriangleArea2() {
    test:assertEquals(triangleArea(2, 2), 2.0, msg = "Triangle area calculation failed");
}

@test:Config { }
function testTriangleArea3() {
    test:assertEquals(triangleArea(10, 8), 40.0, msg = "Triangle area calculation failed");
}