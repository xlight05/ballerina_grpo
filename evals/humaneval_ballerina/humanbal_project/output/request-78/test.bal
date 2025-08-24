import ballerina/test;

@test:Config { }
function testNumericalLetterGrade1() {
    string[] result = numericalLetterGrade([4.0, 3, 1.7, 2, 3.5]);
    string[] expected = ["A+", "B", "C-", "C", "A-"];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config { }
function testNumericalLetterGrade2() {
    string[] result = numericalLetterGrade([1.2]);
    string[] expected = ["D+"];
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config { }
function testNumericalLetterGrade3() {
    string[] result = numericalLetterGrade([0.5]);
    string[] expected = ["D-"];
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}

@test:Config { }
function testNumericalLetterGrade4() {
    string[] result = numericalLetterGrade([0.0]);
    string[] expected = ["E"];
    test:assertEquals(result, expected, msg = "Test case 4 failed");
}

@test:Config { }
function testNumericalLetterGrade5() {
    string[] result = numericalLetterGrade([1.0, 0.3, 1.5, 2.8, 3.3]);
    string[] expected = ["D", "D-", "C-", "B", "B+"];
    test:assertEquals(result, expected, msg = "Test case 5 failed");
}

@test:Config { }
function testNumericalLetterGrade6() {
    string[] result = numericalLetterGrade([0.0, 0.7]);
    string[] expected = ["E", "D-"];
    test:assertEquals(result, expected, msg = "Test case 6 failed");
}