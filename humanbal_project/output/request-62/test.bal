import ballerina/test;

@test:Config { }
function testCircularShift() {
    test:assertEquals(circularShift(100, 2), "001", msg = "Failed for circularShift(100, 2)");
    test:assertEquals(circularShift(12, 2), "12", msg = "Failed for circularShift(12, 2)");
    test:assertEquals(circularShift(97, 8), "79", msg = "Failed for circularShift(97, 8)");
    test:assertEquals(circularShift(12, 1), "21", msg = "Failed for circularShift(12, 1)");
    test:assertEquals(circularShift(11, 101), "11", msg = "Failed for circularShift(11, 101)");
}