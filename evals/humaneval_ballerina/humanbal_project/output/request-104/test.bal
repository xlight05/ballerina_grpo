import ballerina/test;

@test:Config { }
function testEvenOddPalindrome1() {
    int[] result = evenOddPalindrome(123);
    int[] expected = [8, 13];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config { }
function testEvenOddPalindrome2() {
    int[] result = evenOddPalindrome(12);
    int[] expected = [4, 6];
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config { }
function testEvenOddPalindrome3() {
    int[] result = evenOddPalindrome(3);
    int[] expected = [1, 2];
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}

@test:Config { }
function testEvenOddPalindrome4() {
    int[] result = evenOddPalindrome(63);
    int[] expected = [6, 8];
    test:assertEquals(result, expected, msg = "Test case 4 failed");
}

@test:Config { }
function testEvenOddPalindrome5() {
    int[] result = evenOddPalindrome(25);
    int[] expected = [5, 6];
    test:assertEquals(result, expected, msg = "Test case 5 failed");
}

@test:Config { }
function testEvenOddPalindrome6() {
    int[] result = evenOddPalindrome(19);
    int[] expected = [4, 6];
    test:assertEquals(result, expected, msg = "Test case 6 failed");
}

@test:Config { }
function testEvenOddPalindrome7() {
    int[] result = evenOddPalindrome(9);
    int[] expected = [4, 5];
    test:assertEquals(result, expected, msg = "Test case 7 failed");
}

@test:Config { }
function testEvenOddPalindrome8() {
    int[] result = evenOddPalindrome(1);
    int[] expected = [0, 1];
    test:assertEquals(result, expected, msg = "Test case 8 failed");
}