import ballerina/test;

@test:Config { }
function testMedianOddLength() {
    int[] input = [3, 1, 2, 4, 5];
    float result = median(input);
    test:assertEquals(result, 3.0, msg = "Median calculation failed for odd length array");
}

@test:Config { }
function testMedianEvenLength() {
    int[] input = [-10, 4, 6, 1000, 10, 20];
    float result = median(input);
    test:assertEquals(result, 8.0, msg = "Median calculation failed for even length array");
}

@test:Config { }
function testMedianSingleElement() {
    int[] input = [5];
    float result = median(input);
    test:assertEquals(result, 5.0, msg = "Median calculation failed for single element array");
}

@test:Config { }
function testMedianTwoElements() {
    int[] input = [6, 5];
    float result = median(input);
    test:assertEquals(result, 5.5, msg = "Median calculation failed for two element array");
}

@test:Config { }
function testMedianOddLengthLarger() {
    int[] input = [8, 1, 3, 9, 9, 2, 7];
    float result = median(input);
    test:assertEquals(result, 7.0, msg = "Median calculation failed for larger odd length array");
}