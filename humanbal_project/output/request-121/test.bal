import ballerina/test;

@test:Config { }
function testValidDate1() {
    test:assertTrue(validDate("03-11-2000"), msg = "Valid date test failed");
}

@test:Config { }
function testValidDate2() {
    test:assertFalse(validDate("15-01-2012"), msg = "Invalid month test failed");
}

@test:Config { }
function testValidDate3() {
    test:assertFalse(validDate("04-0-2040"), msg = "Invalid day test failed");
}

@test:Config { }
function testValidDate4() {
    test:assertTrue(validDate("06-04-2020"), msg = "Valid date test failed");
}

@test:Config { }
function testValidDate5() {
    test:assertTrue(validDate("01-01-2007"), msg = "Valid date test failed");
}

@test:Config { }
function testValidDate6() {
    test:assertFalse(validDate("03-32-2011"), msg = "Invalid day for March test failed");
}

@test:Config { }
function testValidDate7() {
    test:assertFalse(validDate(""), msg = "Empty string test failed");
}

@test:Config { }
function testValidDate8() {
    test:assertFalse(validDate("04-31-3000"), msg = "Invalid day for April test failed");
}

@test:Config { }
function testValidDate9() {
    test:assertTrue(validDate("06-06-2005"), msg = "Valid date test failed");
}

@test:Config { }
function testValidDate10() {
    test:assertFalse(validDate("21-31-2000"), msg = "Invalid month test failed");
}

@test:Config { }
function testValidDate11() {
    test:assertTrue(validDate("04-12-2003"), msg = "Valid date test failed");
}

@test:Config { }
function testValidDate12() {
    test:assertFalse(validDate("04122003"), msg = "Wrong format test failed");
}

@test:Config { }
function testValidDate13() {
    test:assertFalse(validDate("20030412"), msg = "Wrong format test failed");
}

@test:Config { }
function testValidDate14() {
    test:assertFalse(validDate("2003-04"), msg = "Incomplete date test failed");
}

@test:Config { }
function testValidDate15() {
    test:assertFalse(validDate("2003-04-12"), msg = "Wrong format test failed");
}

@test:Config { }
function testValidDate16() {
    test:assertFalse(validDate("04-2003"), msg = "Incomplete date test failed");
}

@test:Config { }
function testValidDate17() {
    test:assertFalse(validDate("06/04/2020"), msg = "Wrong separator test failed");
}