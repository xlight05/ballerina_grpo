# Programs and modules

Every Ballerina program consists of modules. Modules are one or more `.bal` files. The module names take the form `org/x.y.z`.


```ballerina
// This import declaration binds the prefix `io` to the `ballerina/io` package. 
// The prefix by default comes from the last part of the package name.

// The `ballerina` org name is reserved for the Ballerina library packages.
import ballerina/io;

// `main` function is the program entry point. 
// `public` makes the function visible outside the package.
public function main() {
    // Here `io:println` means function `println` is in the package bound to prefix `io`.
    io:println("Hello, World!");
}
```


Output:
$ bal run programs_and_modules.bal
Hello, World!


# Main function

The `main` function is the program entry point and the `public` keyword makes this function visible outside the module. It is a compile-time error if visibility is not set to `public` in the `main` function.

The `main` function can accept the command-line arguments and returns `error` or nil. 


```ballerina
import ballerina/io;

// The `main` function can accept command-line arguments and return `error` or `nil`.
public function main(int value) returns error? {
    io:println(value);

    if value >= 3 {
        return error("Input should less than 3");
    }
}
```


Output:
$ bal run main_function.bal -- 5
5
error: Input should less than 3

## Related links
- [Functions](/learn/by-example/functions/)


# Init function

The `init` function will be executed as the last function called in the program initialization phase. Uninitialized module-level `final` or `non-final` variables can be initialized in this function.

The `init` function must not be declared as public. Its return type must be a subtype of `error?` or `()`. It must have no parameters.


```ballerina
import ballerina/io;

// Uninitialized integer variable `value`.
int value;

// Uninitialized final string variable `name`.
final string name;

function init() returns error? {
    // Initialize the `value` variable to 5.
    value = 5;
    // Initialize the final variable greeting to `James`.
    name = "James";
    
    if value > 3 {
        // The initialization will fail with this error message.
        return error("Value should less than 3");
    }
}

public function main() {
    // This will not be executed because the init function returns an error.
    io:println(name);
}
```


Output:
$ bal run init_function.bal
error: Value should less than 3

## Related links
- [Functions](/learn/by-example/functions/)


# Variables and types

A variable has a type, which constrains what values the variable can hold. There is a built-in set of named types, including `int`, `float`, `boolean`, `string`.


```ballerina
import ballerina/io;

// Modules and functions can declare variables. You can see both in this example.
// Here we declare a variable `greeting` of type `string` and initialize it to `"Hello"`.
string greeting = "Hello";

public function main() {
    // Assignments are statements not expressions.
    string name = "Ballerina";

    io:println(greeting, " ", name);
}
```


Output:
$ bal run variables_and_types.bal
Hello Ballerina


# Identifiers

Identifier syntax is similar to C. Keywords are reserved.


```ballerina
import ballerina/io;

// You can have Unicode identifiers.
function พิมพ์ชื่อ(string ชื่อ) {
    // Use \u{H} to specify character using Unicode code point in hex.
   io:println(ชื่\u{E2D});
}

// Prefix reserved keywords with a single quote.
string 'from = "contact@ballerina.io";

// Prefix non-identifier character with a \\.
string first\ name = "Ballerina";

public function main() {
    พิมพ์ชื่อ("ආයුබෝවන්");
}
```


Output:
$ bal run identifiers.bal
ආයුබෝවන්

