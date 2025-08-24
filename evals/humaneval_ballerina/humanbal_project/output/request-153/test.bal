import ballerina/test;

@test:Config { }
function testFindMax1() {
    test:assertEquals(findMax(["name", "of", "string"]), "string");
}

@test:Config { }
function testFindMax2() {
    test:assertEquals(findMax(["name", "enam", "game"]), "enam");
}

@test:Config { }
function testFindMax3() {
    test:assertEquals(findMax(["aaaaaaa", "bb", "cc"]), "aaaaaaa");
}

@test:Config { }
function testFindMax4() {
    test:assertEquals(findMax(["abc", "cba"]), "abc");
}

@test:Config { }
function testFindMax5() {
    test:assertEquals(findMax(["play", "this", "game", "of", "footbott"]), "footbott");
}

@test:Config { }
function testFindMax6() {
    test:assertEquals(findMax(["we", "are", "gonna", "rock"]), "gonna");
}

@test:Config { }
function testFindMax7() {
    test:assertEquals(findMax(["we", "are", "a", "mad", "nation"]), "nation");
}

@test:Config { }
function testFindMax8() {
    test:assertEquals(findMax(["this", "is", "a", "prrk"]), "this");
}

@test:Config { }
function testFindMax9() {
    test:assertEquals(findMax(["b"]), "b");
}

@test:Config { }
function testFindMax10() {
    test:assertEquals(findMax(["play", "play", "play"]), "play");
}