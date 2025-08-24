# Functions

Functions are declared using the `function` keyword. It accepts zero or more arguments and returns a single value. The `returns` keyword is used to indicate the return type of the function.

Function parameters are final variables and cannot be modified within the function.


```ballerina
import ballerina/io;

// This function definition has two parameters of type `int`.
// The `returns` clause specifies the type of the return value.
function add(int x, int y) returns int {
    int sum = x + y;
    // The `return` statement returns a value.
    return sum;
}

// The function parameters can have default values.
function calculateWeight(decimal mass, decimal gForce = 9.8) returns decimal {
    return mass * gForce;
}

// The function returns `nil`.
function print(anydata data) {
    io:println(data);
}

public function main() {
    // Invoke the function `add` by passing the arguments.
    int sum = add(5, 11);
    // A function with no return type does not need a variable assignment.
    print(sum);

    // Invoke the `calculateWeight` function with the default arguments.
    print(calculateWeight(5));

    // Invoke the `add` function with the named arguments.
    print(add(x = 5, y = 6));

    // The return value of the function can be ignored by assigning it to `_`.
    _ = calculateWeight(mass = 5, gForce = 10);
}
```


Output:
$ bal run functions.bal
16
49.0
11

## Related links
- [Included record parameters](/learn/by-example/included-record-parameters/)
- [Rest Parameters](/learn/by-example/rest-parameters/)
- [Default values for function parameters](/learn/by-example/default-values-for-function-parameters/)
- [Provide function arguments by name](/learn/by-example/provide-function-arguments-by-name/)
- [Rest arguments](/learn/by-example/rest-arguments/)
- [Function pointers](/learn/by-example/function-pointers/)
- [Function values](/learn/by-example/function-values/)
- [Function types](/learn/by-example/function-types/)
- [Anonymous function](/learn/by-example/anonymous-function/)
- [Function closure](/learn/by-example/function-closure/)


# Included record parameters

Ballerina allows you to define functions with included record parameters using `*T` notation. The function defines records for named parameters, where all the arguments are passed within a record value. But, the caller can pass parameters by name, which are the same as the record field names.


```ballerina
import ballerina/io;

type Options record {|
    boolean verbose = false;
    string? outputFile = ();
|};

// `foo` has a string parameter `inputFile` and an included record parameter of the
// `Options` record type.
function foo(string inputFile, *Options options) {
    io:println("Input File:", inputFile);
    io:println("Options:", options);
}

public function main() {
    // Call `foo()` by directly passing a value of the `Options` record type.
    foo("file.txt", {verbose: true});

    // Pass named arguments having the same names as the fields in the `Options` record.
    foo("file.txt", verbose = true);
}
```


Output:
$ bal run included_record_parameters.bal
Input File:file.txt
Options:{"verbose":true,"outputFile":null}
Input File:file.txt
Options:{"verbose":true,"outputFile":null}


# Rest Parameters

Ballerina supports rest parameters. There can not be another parameter after a rest parameter. 
If a function has a rest parameter, that will be initialized to a newly created list with the remaining arguments in the function.
The inherent type of this list is `T[]` in which `T` is the type of the rest parameter.


```ballerina
import ballerina/io;

function foo(int n, string... s) {
    io:println(n);
    io:println(s[0]);
    io:println(s[1]);
    io:println(s[2]);
    io:println(s);
    io:println(s is string[]);
}

public function main() {
    // The `s` parameter will be `["x", "y", "z"]`.
    foo(1, "x", "y", "z");
}
```


Output:
1
x
y
z
["x","y","z"]
true


# Default values for function parameters

Ballerina allows specifying default values for function parameters. You can use any expression such as a literal or a function call as the default value of a parameter. Additionally, the default value expressions can use the values of the preceding parameters.


```ballerina
import ballerina/io;

// Use the value of the preceding `str` parameter to initialize the `end` parameter.
function subString(string str, int 'start = 0, int end = str.length()) returns string {
    return str.substring('start, end);
}

public function main() {
    // Call the `subString` function using the default values of `start` and `end` parameters.
    io:println(subString("Ballerina Language"));

    // Call the `subString` function by passing a value for the `start` default parameter.
    io:println(subString("Ballerina Language", 10));

    // Call the `subString` function by passing values for `start` and `end` default parameters.
    io:println(subString("Ballerina Language", 10, 14));
}
```


Output:
$ bal default_values_for_function_parameters.bal
Ballerina Language
Language
Lang

## Related links
- [Rest Parameters](/learn/by-example/rest-parameters/)
- [Provide function arguments by name](/learn/by-example/provide-function-arguments-by-name/)
- [Rest arguments](/learn/by-example/rest-arguments/)


# Provide function arguments by name

Ballerina allows you to call functions with named arguments, which do not have to be in the same order as the parameters.
 

```ballerina
import ballerina/io;

function add(int x, int y, int z) {
    io:println("Sum of x, y and z:", x + y + z);
}

public function main() {
    // Calls the `add` function using the positional arguments.
    add(1, 2, 3);

    // Calls the `add` function using the named arguments in the same order as the parameters of the function definition.
    add(x = 1, y = 2, z = 3);

    // Calls the `add` function using the named arguments in a different order from the order of the parameters in the function definition.
    add(z = 3, y = 2, x = 1);

    // Calls the `add` function using a combination of named arguments and positional arguments.
    add(1, z = 3, y = 2);
}
```


Output:
$ bal run provide_function_arguments_by_name.bal
Sum of x, y and z:6
Sum of x, y and z:6
Sum of x, y and z:6
Sum of x, y and z:6

## Related links
- [Functions](/learn/by-example/functions/)
- [Included record parameters](/learn/by-example/included-record-parameters/)
- [Rest arguments](/learn/by-example/rest-arguments/)


# Rest arguments

Ballerina allows you to call functions with rest arguments, with an expression of a mapping or list type, spreading the members of the mapping or the list as individual arguments to the function.

If the type of the expression used in the rest argument is a list type, the rest argument is equivalent to specifying each member of the list value as a positional argument. If it is a mapping type, the rest argument is equivalent to specifying each field of the mapping value as a named argument, where the name and the value of the named argument come from the name and the value of the field. In either case, the static type of the expression must ensure that the equivalent positional and/or named arguments would be valid and that arguments are provided for all the required parameters.
 

```ballerina
import ballerina/http;
import ballerina/io;

// A function to print the sum of two or more integers.
function sum(int first, int second, int... others) {
    int sum = first + second;
    foreach int othVal in others {
        sum += othVal;
    }
    io:println(sum);
}

// A record with some HTTP client configuration values.
type Configuration record {|
    string url;
    decimal timeout;
    http:HttpVersion httpVersion;
|};

// A function that initializes an HTTP client using some configuration.
function initializeHttpClient(string url, decimal timeout, http:HttpVersion httpVersion) {
    // Intialize the client just for demonstration.
    http:Client|error cl = new (url, {timeout, httpVersion});
    if cl is error {
        io:println("Failed to initialize an HTTP client", cl);
        return;
    }
    io:println(
        string `Initialized client with URL: ${url}, timeout: ${timeout}, HTTP version: ${httpVersion}`);
}

public function main() {
    // Call the `sum` function using an array of length 4 as a rest argument.
    int[4] ints1 = [1, 2, 3, 4];
    sum(...ints1);

    // Since the `sum` function has two required parameters, when providing only a list rest 
    // argument, the length of the list should be guaranteed by the static type to be at
    // least 2.
    // Call the `sum` function using a tuple with at least two members.
    [int, int, int...] ints2 = [5, 6];
    sum(...ints2);

    // A rest argument can be used along with positional arguments, 
    // providing only some of the arguments.
    // Call the `sum` function with a rest argument after two positional arguments.
    sum(5, 6, ...ints1);

    // Call the `sum` function with a rest argument after one positonal argument.
    // Note how the rest argument provides arguments for both a required parameter
    // and the rest parameter. Since only one positional argument is provided, the list
    // type of the expression used in the rest argument should guarantee the presence of 
    // at least one member in the list to provide an argument for the second required parameter.
    [int, int...] ints3 = [5, 6, 7];
    sum(4, ...ints3);

    // Call the `initializeHttpClient` function using a record value in the rest argument
    // providing values for all the parameters.
    Configuration config1 = {httpVersion: http:HTTP_2_0, url: "http://localhost:8080", timeout: 60};
    initializeHttpClient(...config1);

    // Call the `initializeHttpClient` function using a positional argument and a rest argument with 
    // a record value. The positional argument provides the argument for the first parameter (`url`) and the 
    // rest argument provides values for the other two parameters. 
    record {|
        decimal timeout;
        http:HttpVersion httpVersion;
    |} config2 = {httpVersion: http:HTTP_1_1, timeout: 15};
    initializeHttpClient("http://localhost:8080", ...config2);
}
```


Output:
$ bal run rest_arguments.bal
10
11
21
22
Initialized client with URL: http://localhost:8080, timeout: 60, HTTP version: 2.0
Initialized client with URL: http://localhost:8080, timeout: 15, HTTP version: 1.1

## Related links
- [Functions](/learn/by-example/functions/)
- [Provide function arguments by name](/learn/by-example/provide-function-arguments-by-name/)
- [Included record parameters](/learn/by-example/included-record-parameters/)
- [Aggregation](/learn/by-example/aggregation/)


# Function pointers

Ballerina allows you to define variables (function pointers) of function types. The name of the function variable serves as a reference to that function when it is used in an expression context. A function pointer can be invoked similarly to how a normal function is invoked.


```ballerina
import ballerina/io;

function add(int v1, int v2) returns int {
    return v1 + v2;
}

int num1 = 10;
int num2 = 100;

// In this example, the function pointer with default values for function pointer parameters is used 
// as a parameter. 
function executeWithDefaultValues(function (int a = num1, int b = num2) returns int func) returns int {
    return func();
}

//  In this example, the function pointer without default values for the function pointer parameters is used 
// as a parameter. 
function execute(function (int, int) returns int func, int v1, int v2) returns int {
    return func(v1, v2);
}

public function main() {
    // The `add` function names serve as a function pointer argument in the
    // call to the `executeWithDefaultValues` and `execute` functions.
    io:println("Add num1 & num2: ", executeWithDefaultValues(add));
    io:println("Add 1 & 2: ", execute(add, 1, 2));
}
```


Output:
$ bal run function_pointers.bal
Add num1 & num2: 110
Add 1 & 2: 3

## Related links
- [Functions values](/learn/by-example/function-values/)
- [Default values for function parameters](/learn/by-example/default-values-for-function-parameters/)
- [Function types](/learn/by-example/function-types/)


# Function values

In Ballerina, a function is also a value implying that it can be stored in variables and passed to or returned from the functions.  A function value can be executed by calling it. A function value cannot be assigned to a defined function name.


```ballerina
import ballerina/io;
 
// Module-level function definition.
function isEven(int n) returns boolean {
   return n % 2 == 0;
}
 
public function main() {
   // The `isEven` function is referred as a value.
   function (int n) returns boolean f = isEven;

   // The function values can be executed like regular function calls.
   io:println(f(5));
   io:println(f(6));
}
```


Output:
$ bal run function_values.bal
false
true

## Related links
- [Functions](/learn/by-example/functions/)
- [Function pointers](/learn/by-example/function-pointers/)
- [Function types](/learn/by-example/function-types/)


# Function types
In Ballerina, the function type is a separate basic type. The syntax for a function type looks like a function definition without a function name. 

When assigning a function value to a variable of the function type, the function signatures must be equal. However, parameters may have default values in either the function value or the function type or both. If a default value is provided in both the function value and function type, the default value in the function type will be used when the function is invoked.


```ballerina
import ballerina/io;

// Function type syntax.
type IntFilter function (int num) returns boolean;

// Module-level function definition.
function isEven(int n) returns boolean {
    return n % 2 == 0;
}

public function main() {
    // Type of the `evenFunc1` variable is the `IntFilter` function type.
    IntFilter evenFunc1 = isEven;
    io:println(evenFunc1(5));
    io:println(evenFunc1(6));

    // Type of the `evenFunc2` variable is the `function (int num = 5) returns boolean` function type.
    function (int num = 5) returns boolean evenFunc2 = isEven;

    // Invoke the function with the default value defined in the function type.
    io:println(evenFunc2());
    // Invoke the function with the passed argument.
    io:println(evenFunc2(6));

    function (int num = 6) returns boolean evenFunc3 = isolated function(int n = 5) returns boolean {
        return n % 2 == 0;
    };

    // Invoke the function with `6` as the default value for the parameter `num`.
    io:println(evenFunc3());
}
```


Output:
$ bal run function_types.bal
false
true
false
true
true

## Related links
- [Function values](/learn/by-example/function-values/)
- [Anonymous function](/learn/by-example/anonymous-function/)
- [Default values for function parameters](/learn/by-example/default-values-for-function-parameters/)
- [Function pointers](/learn/by-example/function-pointers/)


# Anonymous function

The anonymous function is used to create function values. There are two different kinds of syntaxes in Ballerina to create anonymous functions. One is an explicit anonymous function of which the function is specified explicitly as usual with a function signature. The second is to infer an anonymous function of which the function type is inferred from the expected type.


```ballerina
import ballerina/io;

public function main() {
    // Infer anonymous function.
    // The type of `x` is inferred from the function signature in the expected type.
    function (int) returns int increment = x => x + 1;
    io:println(increment(1));

    // The type of `x` and `y` are inferred from the function signature in the expected type.
    function (int, int) returns int add = (x, y) => x + y;
    io:println(add(1, 2));

    // The explicit anonymous function.
    // The type of the `x` parameter is explicitly defined in the function signature.
    var incrementByTwo = function(int x) returns int => x + 2;
    io:println(incrementByTwo(1));

    // The type of the `x` and `y` parameters are explicitly defined in the function signature.
    var subtract = function(int x, int y) returns int {
        return x - y;
    };
    io:println(subtract(2, 1));
}
```


Output:
$ bal run anonymous_function.bal
2
3
3
1

## Related links
- [Functions values](/learn/by-example/function-values/)
- [Function types](/learn/by-example/function-types/)


# Function closure

The object constructor and function can work as a closure, that can access variables outside of its own scope. It is a compile-time error to have parameter names similar to the outer-scope variable names.


```ballerina
import ballerina/io;

public function main() {
    string[] names = ["Ana", "Alice", "Bob"];

    // Define a function to modify and return the variable 'names' that are declared outside the scope.
    var addName = function(string value) returns string[] {
        // Access the variable `names` as closure within the `addName` inner function.
        names.push(value);
        return names;
    };

    io:println(addName("James"));
    io:println(names);
}
```


Output:
$ bal run function_closure.bal
["Ana","Alice","Bob","James"]
["Ana","Alice","Bob","James"]

## Related links
- [Function values](/learn/by-example/function-values/)
- [Anonymous function](/learn/by-example/anonymous-function/)

