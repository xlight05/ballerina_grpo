import ballerina/test;

@test:Config { }
function testFixSpaces1() {
    string result = fixSpaces("Example");
    test:assertEquals(result, "Example", msg = "Failed for 'Example'");
}

@test:Config { }
function testFixSpaces2() {
    string result = fixSpaces("Mudasir Hanif ");
    test:assertEquals(result, "Mudasir_Hanif_", msg = "Failed for 'Mudasir Hanif '");
}

@test:Config { }
function testFixSpaces3() {
    string result = fixSpaces("Yellow Yellow  Dirty  Fellow");
    test:assertEquals(result, "Yellow_Yellow__Dirty__Fellow", msg = "Failed for 'Yellow Yellow  Dirty  Fellow'");
}

@test:Config { }
function testFixSpaces4() {
    string result = fixSpaces("Exa   mple");
    test:assertEquals(result, "Exa-mple", msg = "Failed for 'Exa   mple'");
}

@test:Config { }
function testFixSpaces5() {
    string result = fixSpaces("   Exa 1 2 2 mple");
    test:assertEquals(result, "-Exa_1_2_2_mple", msg = "Failed for '   Exa 1 2 2 mple'");
}