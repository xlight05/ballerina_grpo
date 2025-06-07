import ballerina/test;

@test:Config { }
function testSeparateParenGroups1() {
    string[] result = separateParenGroups("(()()) ((())) () ((())()())");
    string[] expected = ["(()())", "((()))", "()", "((())()())"];
    test:assertEquals(result, expected, msg = "Test case 1 failed");
}

@test:Config { }
function testSeparateParenGroups2() {
    string[] result = separateParenGroups("() (()) ((())) (((())))");
    string[] expected = ["()", "(())", "((()))", "(((())))"]; 
    test:assertEquals(result, expected, msg = "Test case 2 failed");
}

@test:Config { }
function testSeparateParenGroups3() {
    string[] result = separateParenGroups("(()(())((())))");
    string[] expected = ["(()(())((())))"]; 
    test:assertEquals(result, expected, msg = "Test case 3 failed");
}

@test:Config { }
function testSeparateParenGroups4() {
    string[] result = separateParenGroups("( ) (( )) (( )( ))");
    string[] expected = ["()", "(())", "(()())"]; 
    test:assertEquals(result, expected, msg = "Test case 4 failed");
}