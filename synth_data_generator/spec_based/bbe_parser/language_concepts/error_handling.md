# Error handling

Usually, a function handles errors by passing them up to its caller. The `main` function can also return an `error` value.


```ballerina
import ballerina/io;

// Converts `bytes` to a `string` value and then to an `int` value.
function intFromBytes(byte[] bytes) returns int|error {

    string|error ret = string:fromBytes(bytes);

    // The `is` operator can be used to distinguish errors from other values.
    if ret is error {
        return ret;
    } else {
        return int:fromString(ret);
    }
}

// The `main` function can return an `error` value.
public function main() returns error? {

    int|error res = intFromBytes([104, 101, 108, 108, 111]);
    
    if res is error {
        // The `check` expression is the shorthand for this pattern of
        // checking if a value is an `error` value and it is returning that value.
        return res;
    } else {
        io:println("result: ", res);
        return;
    }
}
```


Output:
$ bal run error_handling.bal
error: {ballerina/lang.int}NumberParsingError {"message":"'string' value 'hello' cannot be converted to 'int'"}


# Check expression

If an expression can evaluate to an error value, you can use the `check` expression to indicate that you want the execution of the current block to terminate with that error as the result. This results in the error value being returned from the current function/worker, unless the `check` expression is used in a failure-handling statement (e.g., statement with on fail, retry statement).


```ballerina
import ballerina/io;

// Convert `bytes` to a `string` value and then to an `int` value.
function intFromBytes(byte[] bytes) returns int|error {
    string|error res = string:fromBytes(bytes);
    // Explicitly check if the result is an error and 
    // immediately return if so.
    if res is error {
        return res;
    }
    return int:fromString(res);
}

// Same as `intFromBytes` but with `check` instead of explicitly checking for error and returning.
function intFromBytesWithCheck(byte[] bytes) returns int|error {
    string str = check string:fromBytes(bytes);
    return int:fromString(str);
}

public function main() {
    int|error res1 = intFromBytesWithCheck([104, 101, 108, 108, 111]);
    io:println(res1);
    int|error res2 = intFromBytes([104, 101, 108, 108, 111]);
    io:println(res2);
}
```


Output:
$ bal run check_expression.bal
error("{ballerina/lang.int}NumberParsingError",message="'string' value 'hello' cannot be converted to 'int'")
error("{ballerina/lang.int}NumberParsingError",message="'string' value 'hello' cannot be converted to 'int'")

+ [`check` semantics](https://ballerina.io/learn/concurrency/#check-semantics)


# Error subtyping

If we want to identify if a given `error` type (say `ESub`) is a subtype of another error type (say `ESuper`), first we need to check if `ESuper` is a distinct error type. If it is not, then `ESub` is a subtype if and only if the detail type of `ESub` is a subtype of the detail type of `ESuper`.

If more explicit control over error type relations is desired you can use `distinct` error types. Each declaration of a distinct error type has a unique type ID. If `ESuper` is a distinct error type there is the additional requirement that the type ID set of `ESub` must contain all the type IDs of `ESuper`. In other words, with distinct error types, typing relationships can be made more like nominal typing.

Note that you can create subtypes of distinct error types by intersecting them with other error types.


```ballerina
import ballerina/io;

type InvalidIntDetail record {|
    int value;
|};

// Subtype of `InvalidIntDetail`.
type InvalidI32Detail record {|
    int:Signed32 value;
|};

// Error with the `InvalidIntDetail` type as the detail type.
type InvalidIntError error<InvalidIntDetail>;

// Error with `InvalidI32Detail` as the detail type. Thus it is a subtype of `InvalidIntError`.
type InvalidI32Error error<InvalidI32Detail>;

// Distinct error with the `InvalidIntDetail` type as the detail type and a unique type ID.
// Therefore, this is a proper subtype of `InvalidIntError`, but doesn't have a subtype relationship 
// with `AnotherDistinctIntError` because they have different type IDs.
type DistinctIntError distinct error<InvalidIntDetail>;

// Another distinct error with `InvalidIntDetail` as the detail type, but a different type ID to `DistinctIntError`
// This is also a proper subtype of `InvalidIntError`, but doesn't have a subtype relationship with `DistinctIntError`
type AnotherDistinctIntError distinct error<InvalidIntDetail>;

public function main() {
    InvalidI32Error e1 = createInvalidI32Error(5);
    io:println(e1 is InvalidIntError);

    InvalidIntError e2 = createInvalidIntError(5);
    io:println(e2 is DistinctIntError);

    DistinctIntError e3 = createDistinctInvalidIntError(5);
    // This is true because `InvalidInt` is not a distinct type, thus it ignores the type id of `e3`.
    io:println(e3 is InvalidIntError);

    // This is false because `DistinctIntError` and `AnotherDistinctIntError` have different type ids.
    io:println(e3 is AnotherDistinctIntError);
}

// Helper functions to create errors.
function createInvalidIntError(int value) returns InvalidIntError {
    return error("Invalid int", value = value);
}

function createDistinctInvalidIntError(int value) returns DistinctIntError {
    return error("Invalid int", value = value);
}

function createInvalidI32Error(int:Signed32 value) returns InvalidI32Error {
    return error("Invalid i32", value = value);
}
```


Output:
$ bal run error_subtyping.bal
true
false
true
false

## Related links
- [Type intersection for error types](https://ballerina.io/learn/by-example/error-type-intersection/)


# Panics

Ballerina distinguishes normal errors from abnormal errors. Normal errors are handled by returning error values. This signals to the caller that they must handle the error. In contrast, abnormal errors such as division by 0 and out-of-memory are typically unrecoverable errors and we need to terminate the execution of the program. This is achieved by a panic statement with an expression that results in an error value such as the error constructor. At runtime, evaluating a panic statement first creates the error value by evaluating the expression and then starts stack unwinding, unless it encounters a `trap` expression. 


```ballerina
import ballerina/io;

// `n` must not be `0`.
function divide(int m, int n) returns int {

    if n == 0 {
        // Panic if `n` is `0`.
        panic error("division by 0");

    }
    return m / n;
}

public function main() {
    
    // Even though `divide(1, 0)` panics, due to the trap expression, the program will not terminate here.
    int|error x = trap divide(1, 0);

    if x is error {
        io:println(x);
    }
    
    int y = divide(1, 0);

    // If `divide(1, 0)` panics, the program will terminate and the following code will not be
    // executed.
    io:println(y);

}
```


Output:
$ bal run panics.bal
error("division by 0")
error: division by 0
        at panics:divide(panics.bal:8)
           panics:main(panics.bal:23)


# Trap expression

If you have an expression such as a function call that can potentially trigger a panic you can use a `trap` expression to prevent further unwinding of the stack. Then if the evaluation of the expression triggers a panic you will get the `error` value associated with the panic. Otherwise, you will get the result of the expression.


```ballerina
import ballerina/io;

function hereBeDragons() returns int {
    // Trigger a panic deep within the call stack. 
    alwaysPanic();
}

// Return type `never` indicate that this function will never return normally. I.e., it will always panic.
function alwaysPanic() returns never {
    panic error("deep down in the code");
}

public function main() {
    // Division by 0 triggers a panic. 
    int|error result = trap 1 / 0;
    if result is error {
        io:println("Error: ", result);
    }
    // Calling the `hereBeDragons` function triggers a panic deep within the call stack, which is trapped here.
    int|error result2 = trap hereBeDragons();
    if result2 is error {
        io:println("Error: ", result2);
    }
    // This will trigger a panic which is not trapped. Thus it will terminate the program.
    int result3 = hereBeDragons();
    io:println("Result: ", result3);
}
```


Output:
$ bal run trap_expression.bal
Error: error("{ballerina}DivisionByZero",message=" / by zero")
Error: error("deep down in the code")
error: deep down in the code
	at trap_expression:alwaysPanic(trap_expression.bal:10)
	   trap_expression:hereBeDragons(trap_expression.bal:5)
	   trap_expression:main(trap_expression.bal:25)

+ [Panics](https://ballerina.io/learn/by-example/panics/)


# Type intersection for error types

If you intersect two `error` types, the resulting type's detail type is the intersection of the detail types of both types. Furthermore, if any of the types being intersected is a distinct type, then the resultant type's type ID set includes all the type IDs of that type. Thus it is a subtype of both types. This way, you can create an error type that is a subtype of multiple distinct types and also use a more specific detail type.


```ballerina
import ballerina/io;

type InputErrorDetail record {|
    int|string value;
|};

type NumericErrorDetail record {|
    int|float value;
|};

type InputError error<InputErrorDetail>;

type NumericError error<NumericErrorDetail>;

// `NumericInputError` has detail type, `record {| int value |}`.
type NumericInputError InputError & NumericError;

type DistinctInputError distinct error<InputErrorDetail>;

type DistinctNumericError distinct error<NumericErrorDetail>;

// `DistinctNumericInputError` has type IDs of both `DistinctInputError` and `DistinctNumericError`.
type DistinctNumericInputError DistinctInputError & DistinctNumericError;

public function main() {
    NumericInputError e1 = error("Numeric input error", value = 5);
    // `e1` belongs to `InputError` since its detail type is a subtype of `InputErrorDetail`.
    io:println(e1 is InputError);

    // `e1` doesn't belong to `DistinctInputError` since it doesn't have the type ID of `DistinctInputError`.
    io:println(e1 is DistinctInputError);

    DistinctNumericInputError e2 = error("Distinct numeric input error", value = 5);
    // `e2` belongs to `InputError` since its detail type is a subtype of `InputErrorDetail`.
    io:println(e2 is InputError);

    // `e2` belongs to `DistinctInputError` since its type ID set includes the type id of `DistinctInputError`.
    io:println(e2 is DistinctInputError);
}
```


Output:
$ bal run error_type_intersection.bal
true
false
true
true

+ [Error subtyping](https://ballerina.io/learn/by-example/error-subtyping/)


# Error detail

Error detail is a map that contains arbitrary extra details about the context of the error. The `error<T>` type describes an error value with a detail map that has the type `T`. Named arguments of the error constructor specify the fields of the detail record. An immutable copy of each field is made in the detail record using the `cloneReadOnly` function.


```ballerina
import ballerina/io;

// `err` is an error type constructed from named arguments to add some details to the error value.
error err = error("Whoops", httpCode = 27);

// The `HttpDetail` type is a record type that defines the`httpCode` field  of type `int`.
type HttpDetail record {
    int httpCode;
};

// When included in the declaration of the `error<HttpDetail>` error type, it uses the
// `HttpDetail` record type as the error detail record.
error<HttpDetail> httpError = error("Whoops", httpCode = 27);

// The `error:detail()` lang library function facilitates extracting the detail value
// out of the error.
HttpDetail d = httpError.detail();

public function main() {
    io:println(d);
}
```


Output:
$ bal run error_detail.bal
{"httpCode":27}


# Error cause

Ballerina facilitates having a cause in an error value. It can be passed as a positional argument to the error constructor. The cause argument is optional in the error constructor.


```ballerina
import ballerina/io;

function foo(string s) returns error|int {
    var res = int:fromString(s);
    if res is error {
        // The error constructor is called with the additional argument `res`, which is the
        // error returned in case the `int:fromString()` function returns an error.
        // This creates an error with a specified error and cause.
        return error("not an integer", res);
    } else {
        return res;
    }
}

public function main() {
    error|int result = foo("1.1");
    io:println(result);

    if (result is error) {
        // The `error:cause()` lang library function can be used to extract the cause
        // from an error.
        io:println(result.cause());
    }
}
```


Output:
$ bal run error_cause.bal
error("not an integer",error("{ballerina/lang.int}NumberParsingError",message="'string' value '1.1' cannot be converted to 'int'"))
error("{ballerina/lang.int}NumberParsingError",message="'string' value '1.1' cannot be converted to 'int'")

