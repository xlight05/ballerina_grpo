import ballerina/test;

@test:Config { }
function testCountNumsEmpty() {
    test:assertEquals(countNums([]), 0);
}

@test:Config { }
function testCountNumsNegativeAndZero() {
    test:assertEquals(countNums([-1, -2, 0]), 0);
}

@test:Config { }
function testCountNumsMixed1() {
    test:assertEquals(countNums([1, 1, 2, -2, 3, 4, 5]), 6);
}

@test:Config { }
function testCountNumsMixed2() {
    test:assertEquals(countNums([1, 6, 9, -6, 0, 1, 5]), 5);
}

@test:Config { }
function testCountNumsMixed3() {
    test:assertEquals(countNums([1, 100, 98, -7, 1, -1]), 4);
}

@test:Config { }
function testCountNumsMixed4() {
    test:assertEquals(countNums([12, 23, 34, -45, -56, 0]), 5);
}

@test:Config { }
function testCountNumsWithZero() {
    test:assertEquals(countNums([0, 1]), 1);
}

@test:Config { }
function testCountNumsSingle() {
    test:assertEquals(countNums([1]), 1);
}