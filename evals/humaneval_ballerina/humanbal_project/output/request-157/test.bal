import ballerina/test;

@test:Config {}
function testStringToMd5HelloWorld() {
    string? result = stringToMd5("Hello world");
    test:assertEquals(result, "3e25960a79dbc69b674cd4ec67a72c62", msg = "MD5 hash for 'Hello world' is incorrect");
}

@test:Config {}
function testStringToMd5EmptyString() {
    string? result = stringToMd5("");
    test:assertEquals(result, (), msg = "Empty string should return null");
}

@test:Config {}
function testStringToMd5ABC() {
    string? result = stringToMd5("A B C");
    test:assertEquals(result, "0ef78513b0cb8cef12743f5aeb35f888", msg = "MD5 hash for 'A B C' is incorrect");
}

@test:Config {}
function testStringToMd5Password() {
    string? result = stringToMd5("password");
    test:assertEquals(result, "5f4dcc3b5aa765d61d8327deb882cf99", msg = "MD5 hash for 'password' is incorrect");
}