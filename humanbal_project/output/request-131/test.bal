import ballerina/test;

@test:Config {}
function testCheckIfLastCharIsALetter() {
    test:assertFalse(checkIfLastCharIsALetter("apple"), msg = "Failed for 'apple'");
    test:assertTrue(checkIfLastCharIsALetter("apple pi e"), msg = "Failed for 'apple pi e'");
    test:assertFalse(checkIfLastCharIsALetter("eeeee"), msg = "Failed for 'eeeee'");
    test:assertTrue(checkIfLastCharIsALetter("A"), msg = "Failed for 'A'");
    test:assertFalse(checkIfLastCharIsALetter("Pumpkin pie "), msg = "Failed for 'Pumpkin pie '");
    test:assertFalse(checkIfLastCharIsALetter("Pumpkin pie 1"), msg = "Failed for 'Pumpkin pie 1'");
    test:assertFalse(checkIfLastCharIsALetter(""), msg = "Failed for empty string");
    test:assertFalse(checkIfLastCharIsALetter("eeeee e "), msg = "Failed for 'eeeee e '");
    test:assertFalse(checkIfLastCharIsALetter("apple pie"), msg = "Failed for 'apple pie'");
    test:assertFalse(checkIfLastCharIsALetter("apple pi e "), msg = "Failed for 'apple pi e '");
}