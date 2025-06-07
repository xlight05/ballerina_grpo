import ballerina/test;

@test:Config { }
function testMeanAbsoluteDeviation1() {
    float result = meanAbsoluteDeviation([1.0, 2.0]);
    test:assertEquals(result, 0.5, msg = "MAD calculation failed for [1.0, 2.0]");
}

@test:Config { }
function testMeanAbsoluteDeviation2() {
    float result = meanAbsoluteDeviation([1.0, 2.0, 3.0, 4.0]);
    test:assertEquals(result, 1.0, msg = "MAD calculation failed for [1.0, 2.0, 3.0, 4.0]");
}

@test:Config { }
function testMeanAbsoluteDeviation3() {
    float result = meanAbsoluteDeviation([1.0, 2.0, 3.0, 4.0, 5.0]);
    test:assertEquals(result, 1.2, msg = "MAD calculation failed for [1.0, 2.0, 3.0, 4.0, 5.0]");
}