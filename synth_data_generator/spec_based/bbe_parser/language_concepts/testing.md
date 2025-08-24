# Assertions

Testerina has in-built assertions that enable you to assert an outcome against an expected outcome. This example illustrates how to use different assertions.

For more information, see [Testing Ballerina Code](https://ballerina.io/learn/test-ballerina-code/write-tests/#use-assertions) and the [`test` module](https://lib.ballerina.io/ballerina/test/latest/).


```ballerina
import ballerina/test;

@test:Config { }
function testAssertEquals() {
    json a = {name:"John Doe", age:25, address:{city:"Colombo", 
    country:"Sri Lanka"}};
    json b = {name:"John Doe", age:25, address:{city:"Colombo", 
    country:"Sri Lanka"}};
    // Asserts two values for value equality using `assertEquals`.
    test:assertEquals(a, b, msg = "JSON values are not equal");
}

@test:Config { }
function testAssertNotEquals() {
    string s1 = "abc";
    string s2 = "def";
    // Asserts two values for value inequality using `assertNotEquals`.
    test:assertNotEquals(s1, s2, msg = "String values are equal");
}

@test:Config { }
function testAssertTrue() {
    boolean value = true;
    // Asserts if the provided value is `true`.
    test:assertTrue(value, msg = "AssertTrue failed");
}

@test:Config { }
function testAssertFalse() {
    boolean value = false;
    // Asserts if the provided value is `false`.
    test:assertFalse(value, msg = "AssertFalse failed");
}

@test:Config { }
function testAssertFail() {
    boolean flag = true;
    if (flag) {
        return;
    }
    // Intentionally, throws an `AssertionError`.
    test:assertFail(msg = "AssertFailed");
}

class Person {
    public string name = "";
    public int age = 0;
    public Person? parent = ();
    private string email = "default@abc.com";
    string address = "No 20, Palm grove";
}

@test:Config { }
function testAssertExactEquals() {
    Person person1 = new;
    Person person2 = person1;
    // Compares the values for exact equality i.e. whether both refer to the same entity.
    test:assertExactEquals(person1, person2,
        msg = "Objects are not exactly equal");
}

@test:Config { }
function testAssertNotExactEquals() {
    Person person1 = new;
    Person person2 = new;
    // Compares the values for the negation of exact equality.
    test:assertNotExactEquals(person1, person2,
        msg = "Objects are exactly equal");
}
```


Output:
$ bal test test_module

Compiling source
        ballerinatest/test_module:0.1.0

Running tests
    ballerinatest/test_module:0.1.0

                [pass] testAssertEquals
                [pass] testAssertExactEquals
                [pass] testAssertFail
                [pass] testAssertFalse
                [pass] testAssertNotEquals
                [pass] testAssertNotExactEquals
                [pass] testAssertTrue

                7 passing
                0 failing
                0 skipped



# Before and after test

The `before` attribute allows you to execute a function before a test function. Similarly, the `after` attribute can be used to execute a function after a test function.

These annotations can be used to set up the prerequisites and post actions for a test case.

For more information, see [Testing Ballerina Code](https://ballerina.io/learn/test-ballerina-code/execute-tests/#understand-the-test-execution-behavior) and the [`test` module](https://lib.ballerina.io/ballerina/test/latest/).


```ballerina
import ballerina/io;
import ballerina/test;

// Executed before the `testFunction` function.
function beforeFunc() {
    io:println("I'm the before function!");
}

// The Test function.
// The `before` and `after` attributes are used to define the functions
// that need to be executed before and after this test function.
@test:Config {
    before: beforeFunc,
    after: afterFunc
}
function testFunction() {
    io:println("I'm in test function!");
    test:assertTrue(true, msg = "Failed!");
}

// Executed after the `testFunction` function.
function afterFunc() {
    io:println("I'm the after function!");
}
```


Output:
$ bal test test_module

Compiling source
        ballerinatest/test_module:0.1.0

Running tests
    ballerinatest/test_module:0.1.0
I'm the before function!
I'm in test function!
I'm the after function!

        [pass] testFunction

        1 passing
        0 failing
        0 skipped


# Before and after each

The function specified with the `BeforeEach` annotation is executed before every test and the function specified with the `AfterEach` annotation is executed after every test within the test suite. This can be used for repeatedly initializing and tearing down test level aspects before every test function.

For more information, see [Testing Ballerina Code](https://ballerina.io/learn/test-ballerina-code/execute-tests/#understand-the-test-execution-behavior) and the [`test` module](https://lib.ballerina.io/ballerina/test/latest/).


```ballerina
import ballerina/io;
import ballerina/test;

// The `BeforeEach` function is executed before each test function.
@test:BeforeEach
function beforeEachFunc() {
    io:println("I'm the before each function!");
}

// The `AfterEach` function is executed after each test function.
@test:AfterEach
function afterEachFunc() {
    io:println("I'm the after each function!");
}

// A test function.
@test:Config { }
function testFunction1() {
    io:println("I'm in test function 1!");
    test:assertTrue(true, msg = "Failed!");
}

// Another test function.
@test:Config { }
function testFunction2() {
    io:println("I'm in test function 2!");
    test:assertTrue(true, msg = "Failed!");
}
```


Output:
$ bal test test_module

Compiling source
        ballerinatest/test_module:0.1.0

Running tests
        ballerinatest/test_module:0.1.0
I'm the before each function!
I'm in test function 1!
I'm the after each function!
I'm the before each function!
I'm in test function 2!
I'm the after each function!

                [pass] testFunction1
                [pass] testFunction2

                2 passing
                0 failing
                0 skipped



# Before and after groups

The function specified with the `BeforeGroups` annotation is executed once before all the tests belonging to the specified group is executed and the function specified with the `AfterGroups` annotation is executed once after all the tests belonging to the specified group is executed.

For more information, see [Testing Ballerina Code](https://ballerina.io/learn/test-ballerina-code/execute-tests/#understand-the-test-execution-behavior) and the [`test` module](https://lib.ballerina.io/ballerina/test/latest/).


```ballerina
import ballerina/io;
import ballerina/test;

// Executed before the first test function of the group `g1`.
@test:BeforeGroups { value:["g1"] }
function beforeGroupsFunc() {
    io:println("I'm the before groups function!");
}

// Executed after the last test function of the group `g1`.
@test:AfterGroups { value:["g1"] }
function afterGroupsFunc() {
    io:println("I'm the after groups function!");
}

// A test function belonging to the group `g1`.
@test:Config { groups: ["g1"]}
function testFunction1() {
    io:println("I'm in test function 1!");
    test:assertTrue(true, msg = "Failed!");
}

// Another test function.
@test:Config {}
function testFunction2() {
    io:println("I'm in test function 2!");
    test:assertTrue(true, msg = "Failed!");
}
```


Output:
$ bal test test_module

Compiling source
        ballerinatest/test_module:0.1.0

Running tests
        ballerinatest/test_module:0.1.0
I'm the before groups function!
I'm in test function 1!
I'm the after groups function!
I'm in test function 2!

	[pass] testFunction1
	[pass] testFunction2

	2 passing
	0 failing
	0 skipped


# Before and after suite

The `BeforeSuite` annotation allows you to execute a function before executing a test suite. Similarly, the `AfterSuite` annotation can be used to execute a function after a test suite.

A module is considered as a suite in the Test framework. These annotations can be used to set up prerequisites and post actions for a test suite.

For more information, see [Testing Ballerina Code](https://ballerina.io/learn/test-ballerina-code/execute-tests/#understand-the-test-execution-behavior) and the [`test` module](https://lib.ballerina.io/ballerina/test/latest/).


```ballerina
import ballerina/io;
import ballerina/test;

// Executed before all the test functions in the module.
@test:BeforeSuite
function beforeSuit() {
    io:println("I'm the before suite function!");
}

// A Test function.
@test:Config { }
function testFunction1() {
    io:println("I'm in test function 1!");
    test:assertTrue(true, msg = "Failed");
}

// A Test function.
@test:Config { }
function testFunction2() {
    io:println("I'm in test function 2!");
    test:assertTrue(true, msg = "Failed");
}

// Executed after all the test functions in the module.
@test:AfterSuite { }
function afterSuite() {
    io:println("I'm the after suite function!");
}
```


Output:
$ bal test test_module

Compiling source
        ballerinatest/test_module:0.1.0

Running tests
        ballerinatest/test_module:0.1.0
I'm the before suite function!
I'm in test function 1!
I'm in test function 2!
I'm the after suite function!

                [pass] testFunction1
                [pass] testFunction2

                2 passing
                0 failing
                0 skipped


# Data-driven tests

The Ballerina Test framework provides in-built support for data-driven tests. You can specify a function that returns a set of data values as a data-provider to a test function.

The test execution will iterate the same test function over the provided dataset.

For more information, see [Testing Ballerina Code](https://ballerina.io/learn/test-ballerina-code/define-data-driven-tests/) and the [`test` module](https://lib.ballerina.io/ballerina/test/latest/).


```ballerina
import ballerina/io;
import ballerina/test;

// The `dataProvider` attribute is used to specify a data-provider function for the test.
@test:Config {
    dataProvider: stringDataProvider
}
// Data is passed to the function as function parameters.
function testAddingValues(string fValue, string sValue, string result) returns error? {
    int value1 = check 'int:fromString(fValue);
    int value2 = check 'int:fromString(sValue);
    int result1 = check 'int:fromString(result);
    io:println("Input : [" + fValue + "," + sValue + "," + result + "]");
    test:assertEquals(value1 + value2, result1, msg = "Incorrect Sum");
}

// The data provider function, which returns a `string` value-set in array format.
function stringDataProvider() returns (string[][]) {
    return [["1", "2", "3"], ["10", "20", "30"], ["5", "6", "11"]];
}

@test:Config {
    dataProvider: mapDataProvider
}
function mapDataProviderTest(int value1, int value2, string fruit) returns error? {
    io:println("Input : [" + value1.toBalString() + "," + value2.toBalString() + "," + fruit + "]");
    test:assertEquals(value1, value2, msg = "The provided values are not equal");
    test:assertEquals(fruit.length(), 6);
}

// The data provider function, which returns a  data set as a map of tuples.
function mapDataProvider() returns map<[int, int, string]>|error {
    map<[int, int, string]> dataSet = {
        "banana": [10, 10, "banana"],
        "cherry": [5, 5, "cherry"]
    };
    return dataSet;
}
```


Output:
$ bal test test_module
Compiling source
        ballerinatest/test_module:0.1.0

Running tests
        ballerinatest/test_module:0.1.0
Input : [10,10,banana]
Input : [5,5,cherry]
Input : [1,2,3]
Input : [10,20,30]
Input : [5,6,11]

        [pass] mapDataProviderTest#banana
        [pass] mapDataProviderTest#cherry
        [pass] testAddingValues#0
        [pass] testAddingValues#1
        [pass] testAddingValues#2

        5 passing
        0 failing
        0 skipped


# Guarantee test execution order

The `dependsOn` attribute can be used to define a list of functions that the test function depends on. These functions will be executed before the execution of that test.

This allows you to ensure that the tests are being executed in the expected order.

For more information, see [Testing Ballerina Code](https://ballerina.io/learn/test-ballerina-code/test-a-simple-function/) and the [`test` module](https://lib.ballerina.io/ballerina/test/latest/).


```ballerina
import ballerina/io;
import ballerina/test;

// This test function depends on the `testFunction3`.
@test:Config { 
    dependsOn: [testFunction3] }
function testFunction1() {
    io:println("I'm in test function 1!");
    test:assertTrue(true, msg = "Failed!");
}

// This test function depends on the `testFunction1`.
@test:Config { dependsOn: [testFunction1] }
function testFunction2() {
    io:println("I'm in test function 2!");
    test:assertTrue(true, msg = "Failed!");
}

// This will be executed without depending on other functions.
// However, since other functions depend on this function, it will be executed first.
@test:Config { }
function testFunction3() {
    io:println("I'm in test function 3!");
    test:assertTrue(true, msg = "Failed!");
}
```


Output:
$ bal test test_module

Compiling source
        ballerinatest/test_module:0.1.0

Running tests
    ballerinatest/test_module:0.1.0
I'm in test function 3!
I'm in test function 1!
I'm in test function 2!

                [pass] testFunction3
                [pass] testFunction1
                [pass] testFunction2

                3 passing
                0 failing
                0 skipped


# Group tests

You can tag your test cases with a single group name or multiple group names (one or more). This allows you to control the execution of selected tests.

In order to execute tests belonging to a selected test group, you can name the  test groups that are to be executed when you run the tests.

Likewise, you can exclude executing the selected test groups as well.

For more information, see [Testing Ballerina Code](https://ballerina.io/learn/test-ballerina-code/define-test-groups/) and the [`test` module](https://lib.ballerina.io/ballerina/test/latest/).


```ballerina
import ballerina/io;
import ballerina/test;

// Belongs to the test group `g1`.
@test:Config { groups: ["g1"] }
function testFunction1() {
    io:println("I'm in test belonging to group g1!");
    test:assertTrue(true, msg = "Failed!");
}

// Belongs to the test groups `g1` and `g2`.
@test:Config { groups: ["g1", "g2"] }
function testFunction2() {
    io:println("I'm in test belonging to groups g1 and g2!");
    test:assertTrue(true, msg = "Failed!");
}

// Does not belong to any test group.
@test:Config { }
function testFunction3() {
    io:println("I'm the ungrouped test");
    test:assertTrue(true, msg = "Failed!");
}
```

Run the tests belonging to the `g1` and `g2` groups.


Output:
$ bal test --groups g1,g2 testerina_group_tests.bal

Compiling source
    testerina_group_tests.bal

Running tests

    testerina_group_tests.bal
I'm in test belonging to group g1!
I'm in test belonging to groups g1 and g2!

        [pass] testFunction1
        [pass] testFunction2

        2 passing
        0 failing
        0 skipped

Run the tests belonging to the `g1` group.


Output:
$ bal test --groups g1 testerina_group_tests.bal

Compiling source
    testerina_group_tests.bal

Running tests

    testerina_group_tests.bal
I'm in test belonging to group g1!
I'm in test belonging to groups g1 and g2!

        [pass] testFunction1
        [pass] testFunction2

        2 passing
        0 failing
        0 skipped

Run all tests other than the tests belonging to the `g2` group.


Output:
$ bal test --disable-groups g2 testerina_group_tests.bal

Compiling source
    testerina_group_tests.bal

Running tests

    testerina_group_tests.bal
I'm in test belonging to group g1!
I'm the ungrouped test

        [pass] testFunction1
        [pass] testFunction3

        2 passing
        0 failing
        0 skipped


# Function mocking

Mock functions allow you to hide the real function implementation and engage your own definition when running tests. This allows you to isolate your tests from the other modules and functions.

Function mocks can be stubbed with return values or with another user-defined function, which has the same signature as the original function.

For more information, see [Testing Ballerina Code](https://ballerina.io/learn/test-ballerina-code/mocking/#mock-functions) and the [`test` module](https://lib.ballerina.io/ballerina/test/latest/).


```ballerina
// Calls the `intAdd` function and returns the result.
public function addValues(int a, int b) returns int {
    return intAdd(a, b);
}

// Adds two integers and returns the result.
public function intAdd(int a, int b) returns int {
    return (a + b);
}
```


```ballerina
// This demonstrates different ways to mock functions.
import ballerina/test;
import ballerina/io;

// Creates a `MockFunction` for stubbing calls to
// the `intAdd` function of the same module.
@test:Mock { functionName: "intAdd" }
test:MockFunction intAddMockFn = new();

@test:Config {}
function testReturn() {
    // Stubs the calls to return a specific value.
    test:when(intAddMockFn).thenReturn(20);
    // Stubs the calls to return a specific value when
    // specific arguments are provided.
    test:when(intAddMockFn).withArguments(0, 0).thenReturn(-1);

    test:assertEquals(intAdd(10, 6), 20, msg = "function mocking failed");
    test:assertEquals(intAdd(0, 0), -1,
            msg = "function mocking with arguments failed");
}

// Creates a `MockFunction` that should replace the
// imported `io:println` function.
@test:Mock {
    moduleName: "ballerina/io",
    functionName: "println"
}
test:MockFunction printlnMockFn = new();

int tally = 0;

// This has a function signature similar to the `io:println` function.
public function mockPrint(any|error... val) {
    tally = tally + 1;
}

@test:Config {}
function testCall() {
    // Stubs the calls to the `io:println` function
    // to invoke the `mockPrint` function instead.
    test:when(printlnMockFn).call("mockPrint");

    io:println("Testing 1");
    io:println("Testing 2");
    io:println("Testing 3");

    test:assertEquals(tally, 3);
}
```


Output:
$ bal test bbe_mocking

Compiling source
        ballerinatest/bbe_mocking:0.1.0

Running Tests

        bbe_mocking

                [pass] testCall
                [pass] testReturn

                2 passing
                0 failing
                0 skipped


# Object mocking

Object mocking enables controlling the values of member variables and the behavior of the member functions of an object. Mocking of objects can be done in two ways. 

1. Creating a test double - providing an equivalent mock object in place of the real
2. Stubbing the member function or member variable - stubbing the behavior of functions and values of variables
3. Creating a test double is suitable when a single mock function/object can be used throughout all tests whereas stubbing is ideal when defining different behaviors for different test cases is required.

For more information, see [Testing Ballerina Code](https://ballerina.io/learn/test-ballerina-code/mocking/#mock-objects) and the [`test` module](https://lib.ballerina.io/ballerina/test/latest/).


```ballerina
import ballerina/http;
import ballerina/io;
import ballerina/email;

// Sample client that you can use for member access.
public client class ExampleClient {
    public string id;

    public function init(string id) {
        self.id = id;
    }
}

// Client objects are defined globally to be able to replace in the test files.
http:Client clientEndpoint = check new("http://postman-echo.com");
email:SmtpClient smtpClient = check new("localhost", "admin", "admin");
ExampleClient exampleClient = new("originalId");

// Performs two `GET` requests to the specified
// endpoint and returns the response.
function performGet() returns @tainted http:Response {
    io:println("Executing the 1st GET request");
    http:Response response = <http:Response> 
    checkpanic clientEndpoint -> get("/headers");
    io:println("Status code: ", response.statusCode.toString());

    if (response.statusCode == 200) {
        io:println("Executing the 2nd GET request");
        response = <http:Response> checkpanic
        clientEndpoint -> get("/get?test=123",
            {"Sample-Name": "http-client-connector"});
        io:println("Status code: ", response.statusCode.toString());
    }
    return response;
}

// Sends an email to the specified email addresses
// and returns an error if found.
function sendNotification(string[] emailIds) returns error? {
    email:Message msg = {
        'from: "builder@abc.com",
        subject: "Error Alert ...",
        to: emailIds,
        body: ""
    };
    return smtpClient -> sendMessage(msg);
}
```


```ballerina
// This demonstrates different ways to mock a client object.
import ballerina/test;
import ballerina/http;
import ballerina/email;

// The test double of the `http:Client` object with the
// implementation of the required functions.
public client class MockHttpClient {
    remote isolated function get(@untainted string path,
    map<string|string[]>? headers = (),
    http:TargetType targetType = http:Response) returns
    http:Response | anydata | http:ClientError {
        http:Response response = new;
        response.statusCode = 500;
        return response;
    }
}

@test:Config { }
function testTestDouble() {
    // Creates and assigns the defined test-double.
    clientEndpoint = test:mock(http:Client, new MockHttpClient());
    http:Response res = performGet();
    test:assertEquals(res.statusCode, 500);
}

@test:Config { }
function testReturn() {
    // Creates and assigns a default mock object,
    // which subsequently needs to be stubbed.
    clientEndpoint = test:mock(http:Client);
    // Stubs the `get` function to return the specified HTTP response.
    test:prepare(clientEndpoint).when("get").thenReturn(new http:Response());
    http:Response res = performGet();
    test:assertEquals(res.statusCode, 200);
}

@test:Config { }
function testReturnSequence() {
    http:Response mockResponse = new;
    mockResponse.statusCode = 404;

    clientEndpoint = test:mock(http:Client);
    // Stubs the `get` function to return the specified HTTP response
    // for each call (i.e., The first call will return the status code `200`
    // and the second call will return the status code `404`).
    test:prepare(clientEndpoint).when("get").thenReturnSequence(
        new http:Response(), mockResponse);
    http:Response res = performGet();
    test:assertEquals(res.statusCode, 404);
}

@test:Config { }
function testReturnWithArgs() {
    http:Response mockResponse = new;
    mockResponse.statusCode = 404;
    clientEndpoint = test:mock(http:Client);
    // This stubs the `get` function to return the specified HTTP response when the specified
    // argument is passed.
    test:prepare(clientEndpoint).when("get").
    withArguments("/headers").thenReturn(mockResponse);
    // The object and record types should be denoted by the `test:ANY` constant.
    test:prepare(clientEndpoint).when("get").withArguments("/get?test=123")
        .thenReturn(mockResponse);
    http:Response res = performGet();
    test:assertEquals(res.statusCode, 404);
}

@test:Config { }
function testSendNotification() {
    smtpClient = test:mock(email:SmtpClient);
    // Stubs the `send` method of the `mockSmtpClient` to do nothing.
    // This is used for functions with an optional or no return type.
    test:prepare(smtpClient).when("sendMessage").doNothing();
    string[] emailIds = ["user1@test.com", "user2@test.com"];
    error? err = sendNotification(emailIds);
    test:assertEquals(err, ());
}

@test:Config {}
function testMemberVariable() {
    string mockId = "test";
    lock {
        exampleClient = test:mock(ExampleClient);
        // Stubs the value of the `id` to return the specified string.
        test:prepare(exampleClient).getMember("id").thenReturn(mockId);
        test:assertEquals(exampleClient.id, mockId);
    }
}
```


Output:
$ bal test bbe_mocking
Compiling source
        ballerinatest/bbe_mocking:0.1.0

Running Tests

        bbe_mocking
Executing the 1st GET request
Status code: 200
Executing the 2nd GET request
Status code: 200
Executing the 1st GET request
Status code: 200
Executing the 2nd GET request
Status code: 404
Executing the 1st GET request
Status code: 404
Executing the 1st GET request
Status code: 500

                [pass] testMemberVariable
                [pass] testReturn
                [pass] testReturnSequence
                [pass] testReturnWithArgs
                [pass] testSendNotification
                [pass] testTestDouble

                6 passing
                0 failing
                0 skipped

