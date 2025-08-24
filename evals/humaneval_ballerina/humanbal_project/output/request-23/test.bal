import ballerina/test;

@test:Config { }
function testStrLenEmpty() {
    int result = strLen("");
    test:assertEquals(result, 0, msg = "Length of empty string should be 0");
}

@test:Config { }
function testStrLenSingle() {
    int result = strLen("x");
    test:assertEquals(result, 1, msg = "Length of single character string should be 1");
}

@test:Config { }
function testStrLenMultiple() {
    int result = strLen("asdasnakj");
    test:assertEquals(result, 9, msg = "Length of multi-character string should be 9");
}