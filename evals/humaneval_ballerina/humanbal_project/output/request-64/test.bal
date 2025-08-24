import ballerina/test;

@test:Config { }
function testFruitDistribution1() {
    int result = fruitDistribution("5 apples and 6 oranges", 19);
    test:assertEquals(result, 8, msg = "Test case 1 failed");
}

@test:Config { }
function testFruitDistribution2() {
    int result = fruitDistribution("5 apples and 6 oranges", 21);
    test:assertEquals(result, 10, msg = "Test case 2 failed");
}

@test:Config { }
function testFruitDistribution3() {
    int result = fruitDistribution("0 apples and 1 oranges", 3);
    test:assertEquals(result, 2, msg = "Test case 3 failed");
}

@test:Config { }
function testFruitDistribution4() {
    int result = fruitDistribution("1 apples and 0 oranges", 3);
    test:assertEquals(result, 2, msg = "Test case 4 failed");
}

@test:Config { }
function testFruitDistribution5() {
    int result = fruitDistribution("2 apples and 3 oranges", 100);
    test:assertEquals(result, 95, msg = "Test case 5 failed");
}

@test:Config { }
function testFruitDistribution6() {
    int result = fruitDistribution("2 apples and 3 oranges", 5);
    test:assertEquals(result, 0, msg = "Test case 6 failed");
}

@test:Config { }
function testFruitDistribution7() {
    int result = fruitDistribution("1 apples and 100 oranges", 120);
    test:assertEquals(result, 19, msg = "Test case 7 failed");
}