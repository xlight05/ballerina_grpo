import ballerina/test;

@test:Config { }
function testFileNameCheck1() {
    test:assertEquals(fileNameCheck("example.txt"), "Yes", msg = "Failed for example.txt");
}

@test:Config { }
function testFileNameCheck2() {
    test:assertEquals(fileNameCheck("1example.dll"), "No", msg = "Failed for 1example.dll");
}

@test:Config { }
function testFileNameCheck3() {
    test:assertEquals(fileNameCheck("s1sdf3.asd"), "No", msg = "Failed for s1sdf3.asd");
}

@test:Config { }
function testFileNameCheck4() {
    test:assertEquals(fileNameCheck("K.dll"), "Yes", msg = "Failed for K.dll");
}

@test:Config { }
function testFileNameCheck5() {
    test:assertEquals(fileNameCheck("MY16FILE3.exe"), "Yes", msg = "Failed for MY16FILE3.exe");
}

@test:Config { }
function testFileNameCheck6() {
    test:assertEquals(fileNameCheck("His12FILE94.exe"), "No", msg = "Failed for His12FILE94.exe");
}

@test:Config { }
function testFileNameCheck7() {
    test:assertEquals(fileNameCheck("_Y.txt"), "No", msg = "Failed for _Y.txt");
}

@test:Config { }
function testFileNameCheck8() {
    test:assertEquals(fileNameCheck("?aREYA.exe"), "No", msg = "Failed for ?aREYA.exe");
}

@test:Config { }
function testFileNameCheck9() {
    test:assertEquals(fileNameCheck("/this_is_valid.dll"), "No", msg = "Failed for /this_is_valid.dll");
}

@test:Config { }
function testFileNameCheck10() {
    test:assertEquals(fileNameCheck("this_is_valid.wow"), "No", msg = "Failed for this_is_valid.wow");
}

@test:Config { }
function testFileNameCheck11() {
    test:assertEquals(fileNameCheck("this_is_valid.txt"), "Yes", msg = "Failed for this_is_valid.txt");
}

@test:Config { }
function testFileNameCheck12() {
    test:assertEquals(fileNameCheck("this_is_valid.txtexe"), "No", msg = "Failed for this_is_valid.txtexe");
}

@test:Config { }
function testFileNameCheck13() {
    test:assertEquals(fileNameCheck("#this2_i4s_5valid.ten"), "No", msg = "Failed for #this2_i4s_5valid.ten");
}

@test:Config { }
function testFileNameCheck14() {
    test:assertEquals(fileNameCheck("@this1_is6_valid.exe"), "No", msg = "Failed for @this1_is6_valid.exe");
}

@test:Config { }
function testFileNameCheck15() {
    test:assertEquals(fileNameCheck("this_is_12valid.6exe4.txt"), "No", msg = "Failed for this_is_12valid.6exe4.txt");
}

@test:Config { }
function testFileNameCheck16() {
    test:assertEquals(fileNameCheck("all.exe.txt"), "No", msg = "Failed for all.exe.txt");
}

@test:Config { }
function testFileNameCheck17() {
    test:assertEquals(fileNameCheck("I563_No.exe"), "Yes", msg = "Failed for I563_No.exe");
}

@test:Config { }
function testFileNameCheck18() {
    test:assertEquals(fileNameCheck("Is3youfault.txt"), "Yes", msg = "Failed for Is3youfault.txt");
}

@test:Config { }
function testFileNameCheck19() {
    test:assertEquals(fileNameCheck("no_one#knows.dll"), "Yes", msg = "Failed for no_one#knows.dll");
}

@test:Config { }
function testFileNameCheck20() {
    test:assertEquals(fileNameCheck("1I563_Yes3.exe"), "No", msg = "Failed for 1I563_Yes3.exe");
}

@test:Config { }
function testFileNameCheck21() {
    test:assertEquals(fileNameCheck("I563_Yes3.txtt"), "No", msg = "Failed for I563_Yes3.txtt");
}

@test:Config { }
function testFileNameCheck22() {
    test:assertEquals(fileNameCheck("final..txt"), "No", msg = "Failed for final..txt");
}

@test:Config { }
function testFileNameCheck23() {
    test:assertEquals(fileNameCheck("final132"), "No", msg = "Failed for final132");
}

@test:Config { }
function testFileNameCheck24() {
    test:assertEquals(fileNameCheck("_f4indsartal132."), "No", msg = "Failed for _f4indsartal132.");
}

@test:Config { }
function testFileNameCheck25() {
    test:assertEquals(fileNameCheck(".txt"), "No", msg = "Failed for .txt");
}

@test:Config { }
function testFileNameCheck26() {
    test:assertEquals(fileNameCheck("s."), "No", msg = "Failed for s.");
}