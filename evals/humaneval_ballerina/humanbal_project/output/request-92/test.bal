import ballerina/test;

@test:Config { }
function testCheckDictCase1() {
    map<string> dict = {"p": "pineapple", "b": "banana"};
    test:assertTrue(checkDictCase(dict), msg = "Should return true for all lowercase keys");
}

@test:Config { }
function testCheckDictCase2() {
    map<string> dict = {"p": "pineapple", "A": "banana", "B": "banana"};
    test:assertFalse(checkDictCase(dict), msg = "Should return false for mixed case keys");
}

@test:Config { }
function testCheckDictCase3() {
    map<string> dict = {"p": "pineapple", "5": "banana", "a": "apple"};
    test:assertFalse(checkDictCase(dict), msg = "Should return false for numeric keys mixed with lowercase");
}

@test:Config { }
function testCheckDictCase4() {
    map<string> dict = {"Name": "John", "Age": "36", "City": "Houston"};
    test:assertFalse(checkDictCase(dict), msg = "Should return false for mixed case keys");
}

@test:Config { }
function testCheckDictCase5() {
    map<string> dict = {"STATE": "NC", "ZIP": "12345"};
    test:assertTrue(checkDictCase(dict), msg = "Should return true for all uppercase keys");
}

@test:Config { }
function testCheckDictCase6() {
    map<string> dict = {"fruit": "Orange", "taste": "Sweet"};
    test:assertTrue(checkDictCase(dict), msg = "Should return true for all lowercase keys");
}

@test:Config { }
function testCheckDictCase7() {
    map<string> dict = {};
    test:assertFalse(checkDictCase(dict), msg = "Should return false for empty map");
}