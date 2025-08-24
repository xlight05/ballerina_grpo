import ballerina/test;

@test:Config {}
function testXOrY() {
    test:assertEquals(xOrY(7, 34, 12), 34);
    test:assertEquals(xOrY(15, 8, 5), 5);
    test:assertEquals(xOrY(3, 33, 5212), 33);
    test:assertEquals(xOrY(1259, 3, 52), 3);
    test:assertEquals(xOrY(7919, -1, 12), -1);
    test:assertEquals(xOrY(3609, 1245, 583), 583);
    test:assertEquals(xOrY(91, 56, 129), 129);
    test:assertEquals(xOrY(6, 34, 1234), 1234);
    test:assertEquals(xOrY(1, 2, 0), 0);
    test:assertEquals(xOrY(2, 2, 0), 2);
}