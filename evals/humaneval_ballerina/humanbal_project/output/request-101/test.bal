import ballerina/test;

@test:Config { }
function testUniqueDigits1() {
    int[] result = uniqueDigits([15, 33, 1422, 1]);
    int[] expected = [1, 15, 33];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config { }
function testUniqueDigits2() {
    int[] result = uniqueDigits([152, 323, 1422, 10]);
    int[] expected = [];
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config { }
function testUniqueDigits3() {
    int[] result = uniqueDigits([12345, 2033, 111, 151]);
    int[] expected = [111, 151];
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}

@test:Config { }
function testUniqueDigits4() {
    int[] result = uniqueDigits([135, 103, 31]);
    int[] expected = [31, 135];
    test:assertEquals(result, expected, msg = "Test case 4 failed");
}