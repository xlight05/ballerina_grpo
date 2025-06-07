import ballerina/test;

@test:Config { }
function testRescaleToUnit1() {
    float[] result = rescaleToUnit([2.0, 49.9]);
    float[] expected = [0.0, 1.0];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config { }
function testRescaleToUnit2() {
    float[] result = rescaleToUnit([100.0, 49.9]);
    float[] expected = [1.0, 0.0];
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config { }
function testRescaleToUnit3() {
    float[] result = rescaleToUnit([1.0, 2.0, 3.0, 4.0, 5.0]);
    float[] expected = [0.0, 0.25, 0.5, 0.75, 1.0];
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}

@test:Config { }
function testRescaleToUnit4() {
    float[] result = rescaleToUnit([2.0, 1.0, 5.0, 3.0, 4.0]);
    float[] expected = [0.25, 0.0, 1.0, 0.5, 0.75];
    test:assertEquals(result, expected, msg = "Test case 4 failed");
}

@test:Config { }
function testRescaleToUnit5() {
    float[] result = rescaleToUnit([12.0, 11.0, 15.0, 13.0, 14.0]);
    float[] expected = [0.25, 0.0, 1.0, 0.5, 0.75];
    test:assertEquals(result, expected, msg = "Test case 5 failed");
}