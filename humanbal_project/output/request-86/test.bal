import ballerina/test;

@test:Config { }
function testEncryptHi() {
    string result = encrypt("hi");
    test:assertEquals(result, "lm", msg = "encrypt('hi') failed");
}

@test:Config { }
function testEncryptAsdfghjkl() {
    string result = encrypt("asdfghjkl");
    test:assertEquals(result, "ewhjklnop", msg = "encrypt('asdfghjkl') failed");
}

@test:Config { }
function testEncryptGf() {
    string result = encrypt("gf");
    test:assertEquals(result, "kj", msg = "encrypt('gf') failed");
}

@test:Config { }
function testEncryptEt() {
    string result = encrypt("et");
    test:assertEquals(result, "ix", msg = "encrypt('et') failed");
}

@test:Config { }
function testEncryptFaewfawefaewg() {
    string result = encrypt("faewfawefaewg");
    test:assertEquals(result, "jeiajeaijeiak", msg = "encrypt('faewfawefaewg') failed");
}

@test:Config { }
function testEncryptHellomyfriend() {
    string result = encrypt("hellomyfriend");
    test:assertEquals(result, "lippsqcjvmirh", msg = "encrypt('hellomyfriend') failed");
}

@test:Config { }
function testEncryptLongString() {
    string result = encrypt("dxzdlmnilfuhmilufhlihufnmlimnufhlimnufhfucufh");
    test:assertEquals(result, "hbdhpqrmpjylqmpyjlpmlyjrqpmqryjlpmqryjljygyjl", msg = "encrypt long string failed");
}

@test:Config { }
function testEncryptA() {
    string result = encrypt("a");
    test:assertEquals(result, "e", msg = "encrypt('a') failed");
}