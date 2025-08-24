# Structural typing

Typing in Ballerina is structural: a type describes a set of values. Ballerina has semantic subtyping: subtype means subset. Universe of values is partitioned into basic types. Each value belongs to exactly one basic type. You can think of each value as being tagged with its basic type.

There is a complexity in making structural typing work with mutation. 

- Immutable basic types (so far): `nil`, `boolean`, `int`, `float`, `string` 
- Mutable basic types (so far): `array`, `map`, and `record`


```ballerina
import ballerina/io;

public function main() {
    // 1 belongs to `int`.
    io:println(1 is int);
    // [10, 20, 30] belongs to `int[]`.
    io:println([10, 20, 30] is int[]);
}
```


Output:
$ bal run structural_typing.bal
true
true


# Unions

`T1|T2` is the union of the sets described by `T1` and `T2`. `T?` is completely equivalent to `T|()`. Unions are untagged. The `is` operator tests whether a value belongs to a specific type. 

The `is` operator in the condition causes the declared type to be narrowed.


```ballerina
import ballerina/io;

type StructuredName record {
    string firstName;
    string lastName;
};

// A `Name` type value can be either a `StructuredName` or a `string`.
type Name StructuredName|string;

public function main() {
    // `name1` is a `StructuredName`.
    Name name1 = {
        firstName: "Rowan",
        lastName: "Atkinson"
    };
    // `name2` is a `string`.
    Name name2 = "Leslie Banks";

    io:println(nameToString(name1));
    io:println(nameToString(name2));

    map<string|()> grades1 = {
        math: "80",
        physics: (),
        chemistry: "76"
    };
    // Parsing a map with grade values that are either the string
    // representation of an integer or nil results in a map of
    // just the non-nil grades as integers.
    map<int>|error parseGrades1 = parseGrades(grades1);
    io:println(parseGrades1);

    map<string> grades2 = {
        math: "80",
        physics: "N/A",
        chemistry: "76"
    };
    // Attempting to parse a map with string values that
    // are not the string representation of a number results
    // in the function terminating early, returning the error.
    map<int>|error parseGrades2 = parseGrades(grades2);
    io:println(parseGrades2);
}

function nameToString(Name nm) returns string {
    // Checks whether `nm` belongs to `string` type.
    if nm is string {
        // The type of `nm` is narrowed to `string` here.
        // Therefore, you can directly return `nm` from this
        // function that specifies `string` as the return type.
        return nm;
    } else {
        // The type of `nm` is narrowed to `StructuredName` here.
        // Therefore, you can directly access fields defined in
        // the `StructuredName` record.
        return nm.firstName + " " + nm.lastName;
    }
}

function parseGrades(map<string|()> grades) returns map<int>|error {
    map<int> parsedGrades = {};

    foreach [string, string|()] [subject, grade] in grades.entries() {
        // If the `grade` value is `()`, continue on to the next entry.
        if grade is () {
            continue;
        }

        // The type of `grade` is narrowed to `string` here
        // since we won't reach here if the value is `()`, due
        // to the `continue` statement above.
        // Therefore, we can directly use `grade` where a `string`
        // value is expected.
        int|error parsedGrade = int:fromString(grade);

        // If the `parsedGrade` value is an error value, terminate the
        // execution of this function and return the error value.
        if parsedGrade is error {
            return parsedGrade;
        }

        // Since we return the error from the function if `parsedGrade` is `error`,
        // the type of `parsedGrade` is narrowed to `int` here,
        // allowing it to be used as an `int`-typed variable when adding
        // the value to a map of integers.
        parsedGrades[subject] = parsedGrade;
    }

    return parsedGrades;
}
```


Output:
$ bal run unions.bal
Rowan Atkinson
Leslie Banks
{"math":80,"chemistry":76}
error("{ballerina/lang.int}NumberParsingError",message="'string' value 'N/A' cannot be converted to 'int'")


# Errors

Ballerina does not have exceptions. Instead functions report invalid states by returning error values. Each error value has,
1. Message, a human-readable `string` value describing the error.
2. Cause, which is an `error` value if this error was caused due to another error, which needs to be propagated, otherwise nil.
3. Detail, a mapping value consisting of additional information about the error.
4. Stack trace, a snapshot of the state of the execution stack when the error value was created.

Error values are immutable.

You can create a new error value using an error constructor. As the first argument to the error constructor, it expects the message string. As the second argument, you can optionally pass in an `error?` value for cause. Subsequent named arguments, if specified, will be used to create the detail mapping. The stack trace is provided by the runtime.


```ballerina
import ballerina/io;

type Person record {
    string name;
    int age;
};

function validatePeople(Person[] people) returns error? {
    if people.length() == 0 {
        // Create an error value specifying only the error message.
        return error("Expected a non-empty array");
    }

    foreach Person p in people {
        io:println("Validating ", p.name);
        error? err = validatePerson(p);
        if err is error {
            // Create a new error value with the validation error as the cause
            // and the `Person` value for which validation failed in the detail mapping.
            return error("Validation failed for a person", err, person = p);
        }
    }
}

function validatePerson(Person person) returns error? {
    int age = person.age;
    if age < 0 {
        // If validation fails for age, create a new error value specifying
        // an error message and the age value for which validation failed.
        return error("Age cannot be negative", age = age);
    }
}

public function main() {
    Person[] people = [
        {name: "Alice", age: 25},
        {name: "Bob", age: -1},
        {name: "Charlie", age: 30}
    ];
    // Note how the `Person` value after the value for which validation fails is
    // not processed.
    error? err = validatePeople(people);
    if err is error {
        printError(err);
    }
}

// Helper function to print internals of error value.
function printError(error err) {
    io:println("Message: ", err.message());
    io:println("Detail: ", err.detail());
    io:println("Stack trace: ", err.stackTrace());

    error? cause = err.cause();
    if cause is error {
        io:println("Cause:");
        printError(cause);
    }
}
```


Output:
$ bal run error_reporting.bal
Validating Alice
Validating Bob
Message: Validation failed for a person
Detail: {"person":{"name":"Bob","age":-1}}
Stack trace: [callableName: validatePeople  fileName: error_reporting.bal lineNumber: 20,callableName: main  fileName: error_reporting.bal lineNumber: 42]
Cause:
Message: Age cannot be negative
Detail: {"age":-1}
Stack trace: [callableName: validatePerson  fileName: error_reporting.bal lineNumber: 30,callableName: validatePeople  fileName: error_reporting.bal lineNumber: 16,callableName: main  fileName: error_reporting.bal lineNumber: 42]

## Related links
- [Error subtyping](https://ballerina.io/learn/by-example/error-subtyping/)
- [Error cause](https://ballerina.io/learn/by-example/error-cause/)
- [Error detail](https://ballerina.io/learn/by-example/error-detail/)


# Anydata type

The type for plain data is `anydata`. It is a subtype of `any`. `==` and `!=` operators test for deep equality. `x.clone()` returns a deep copy with the same mutability. `x.cloneReadOnly()` returns a deep copy that is immutable. 

Ballerina syntax uses `readonly` to mean immutable. Both `x.clone()` and `x.cloneReadOnly()` do not copy immutable parts of `x`. `const` structures are allowed. Equality and cloning handle cycles.


```ballerina
import ballerina/io;

anydata x1 = [1, "string", true];
// `x1.clone()` returns a deep copy with the same mutability.
anydata x2 = x1.clone();

// Checks deep equality.
boolean eq = (x1 == x2);

public function main() {
    io:println(x2);
    io:println(eq);
}
```


Output:
$ bal run anydata_type.bal
[1,"string",true]
true


# Any type

`any` means any value except an `error` value. Equivalent to a union of all non-error basic types. Use `any|error` for absolutely any value. The `lang.value` lang library contains functions that apply to multiple basic types.


```ballerina
import ballerina/io;

// A variable of type `any` can hold any value except an `error` value.
any x = 1;

public function main() {
    // Can cast `any` to specific type.
    int n = <int>x;
    
    io:println(n);

    // The `lang.value` lang library contains functions that apply to multiple basic types.
    // `x.toString()` converts `x` to a `string`.
    string s = x.toString();

    io:println(s == "1");

    // Can test its type with the `is` operator.
    float f = x is int|float ? <float>x : 0.0;

    io:println(f);
}
```


Output:
$ bal run any_type.bal
1
true
1.0


# Type definitions

A type definition gives a name for a type. The name is just an alias for the type.


```ballerina
import ballerina/io;

// Defines a type named `MapArray`.
type MapArray map<string>[];

public function main() {
    // Creates a `MapArray` value.
    // `arr` has elements which are of `map<string>` type.
    MapArray arr = [
        {"x": "foo"},
        {"y": "bar"}
    ];

    io:println(arr[0]);
}
```


Output:
$ bal run type_definitions.bal
{"x":"foo"}


# `typedesc` Type

The `typedesc` type is a built-in type that represents a type descriptor and is immutable (a subtype of read-only). It has a type parameter that describes the types that are described by the type descriptors that belong to that type descriptor. A `typedesc` value belongs to the `typedesc<T>` type if the type descriptor describes a type that is a subtype of `T`.


```ballerina
import ballerina/io;

type R record {
    int x;
    int y;
};

// `t` is a `typedesc` representing a record type and type `R`, which is a record is
// assigned to it.
typedesc<record {}> t = R;

public function main() {
    R r = {x: 1, y: 2};
    any v = r;

    // The `typeof` operator gets the dynamic type of a value and dynamic types for mutable
    // structures are inherent types.
    // It is retrieving the `typedesc` value of `v` and `t`, which are then compared.
    io:println(typeof v === t);
}
```


Output:
$ bal run typedesc_type.bal
true


# Covariance

Arrays and maps are covariant. Static type-checking guarantees that the result of a read from a mutable structure will be consistent with the static type.

Covariance means that a write to a mutable structure may result in a runtime error. Arrays, maps, and records have an `inherent` type that constrains mutation.


```ballerina
int[] iv = [1, 2, 3];

// Assigning `int[]` to `any[]` is allowed.
// The set of values allowed by `int` is a subset of set of values allowed by `any`
// The set of values allowed by `int[]` is a subset of set of values allowed by `any[]`
any[] av = iv;

public function main() {
    // A runtime error or else `iv[0]` would have the wrong type.
    av[0] = "str";
}
```


Output:
$ bal run covariance.bal
error: {ballerina/lang.array}InherentTypeViolation {"message":"incompatible types: expected 'int', found 'string'"}
        at covariance:main(covariance.bal:10)


# Type inference 

Type inference is local and restricted to a single expression. Overuse of type inference can make the code harder to understand.


```ballerina
import ballerina/io;

// `var` says that the type of the variable is from the type of expression, which is used to initialize it.
var x = "str";

function printLines(string[] sv) {
    // Type inference with a `foreach` statement.
    foreach var s in sv {
        io:println(s);
    }

}

public function main() {
    string[] s = [x, x];
    printLines(s);

    // Infers `x`'s type as `MyClass`.
    var x = new MyClass();
    MyClass _ = x;

    // Infers the class for `new` as `MyClass`.
    MyClass _ = new;

}

class MyClass {
    function foo() {

    }
}
```


Output:
$ bal run type_inference.bal
str
str


# Built-in integer subtypes

Ballerina has one integer type (`int`), which is a 64-bit, signed type. 

The `ballerina/lang.int` lang library defines the following built-in subtypes of this `int` type.

- `int:Signed32`
- `int:Unsigned32`
- `int:Signed16`
- `int:Unsigned16`
- `int:Signed8`
- `int:Unsigned8` (same as `byte`)

The runtime behavior of operations on these subtypes are the same as for the `int` type. Bitwise operations with operands of these types have special typing, which allows using a more specific type for the operation.

Integer subtypes are useful for interfacing with external systems that use these types. They also allow implementations to optimize storage, particularly for arrays.


```ballerina
import ballerina/io;

// The `fn` function accepts an argument that belongs to `int:Unsigned32`
// and prints the result of performing the bitwise `&` operation with 
// the `int:Unsigned16` maximum value.
function fn(int:Unsigned32 val) {
    int:Unsigned16 max = 65535;

    // Bitwise operations have special typing. Since using `&` with operands
    // of types `int:Unsigned32` and `int:Unsigned16` will result in a value
    // that belongs to `int:Unsigned16`, the static type of `val & max` is 
    // considered to be `int:Unsigned16`, which allows the following.
    int:Unsigned16 res = val & max;
    io:println(res);
}

public function main() {
    // Since `72` belongs to `int:Unsigned32`, it can directly be passed as
    // an argument to the `fn` function.
    fn(72);

    // The cast done in the `intFn` function will be successful since `43543`
    // belongs to `int:Unsigned32`.
    intFn(43543);

    // The cast to `int:Unsigned32` panics since `4294967296` is out of range.
    intFn(4294967296);
}

function intFn(int m) {
    // Since an argument of type `int` cannot be passed to the `fn` function 
    // which only accepts values that belong to `int:Unsigned32`, a cast is attempted
    // before passing `m` as an argument to `fn`. The cast attempt will panic if the 
    // value is out of range for `int:Unsigned32`.
    fn(<int:Unsigned32> m);
}
```


Output:
$ bal run built_in_integer_subtypes.bal
72
43543
error: {ballerina}NumberConversionError {"message":"'int' value '4,294,967,296' cannot be converted to 'lang.int:Unsigned32'"}
        at built_in_integer_subtypes:intFn(built_in_integer_subtypes.bal:35)
           built_in_integer_subtypes:main(built_in_integer_subtypes.bal:27)


# Built-in string subtype

The `ballerina/lang.string` lang library defines the `Char` type, which is a built-in subtype of `string`. A string belongs to the `string:Char` type if it has a length of 1.

This subtype is analogous to built-in subtypes of `int` and `xml`.

A `string:Char` value can be converted to a code point, which is represented as an `int` value.


```ballerina
import ballerina/io;

public function main() {
    // A variable of type `string:Char` to which only strings of length 1 can be assigned.
    string:Char ch = "x";
    io:println(ch);
    
    // The `lang.string:toCodePoint` lang library function can be used with 
    // an expression of the `string:Char` type to retrieve the relevant code point value.
    int cp = ch.toCodePointInt();
    io:println(cp);
}
```


Output:
$ bal run built_in_string_subtype.bal
x
120


# `ensureType` function

The `ensureType()` function is a lang library function that is similar to a cast. It takes a `typedesc` value as an argument. It returns an error if the cast is not possible.


```ballerina
import ballerina/io;

function demo(anydata v) returns float|error {
    // `v` is cast to the `float` type by calling `ensureType()`.
    // `ensureType()` returns an error if the cast is not possible unlike the usual cast operation,
    // which panics.
    return v.ensureType(float);
}

public function main() {
    float|error f1 = demo(12.5d);
    io:println(f1);

    float|error f2 = demo("12.5");
    io:println(f2);
}
```


Output:
$ bal run ensureType_function.bal
12.5
error("{ballerina}TypeCastError",message="incompatible types: 'string' cannot be cast to 'float'")


# Dependent types

Ballerina supports a concept called dependent types that makes the return type of a function dependent on the value of a parameter. Unlike the normal convention where the return type is defined independently, here the return type depends on a parameter which is a type descriptor. When the parameter has a default value of `<>` the compiler infers the argument for the parameter from the function call context.


```ballerina
import ballerina/io;

public function main() returns error? {
    string|int s1 =  "Ballerina";
    // `lang.value:ensureType()` is a  is a dependently-typed function.
    // The return type of `ensureType` function is dependent on the
    // value of the parameter, which is `string` type descriptor here.
    string s2 = check s1.ensureType(string);
    io:println(s2);

    json j = 12.5d;
    // `ensureType()` function is called on `j`, and it returns a `float` value which is
    // assigned to `f`, which is of the `float` type.  This happens because the function parameter
    // `t` of `ensureType` has a default value of `<>` which causes the compiler to infer the
    // argument for `t` from the function call context.
    float f = check j.ensureType();
    io:println(f);
}
```


Output:
$ bal run dependent_types.bal
Ballerina
12.5


# Singleton types

A singleton type is a type that contains exactly one value. A singleton type is described using a compile-time constant expression. 

When the simple constant expression is a variable reference to a structured value, the value will be an immutable value. Therefore, a mutable value will not belong to any singleton type.

Unions of singletons enable the definition of more refined types, constraining the value space to include exactly the allowed values, and thereby, removing the need for explicit validation.

The type of a constant is a singleton type and a constant can be used as a singleton type. Enumerations are shorthand for unions of
string constants, and therefore, the members of an enumeration can also be used as singleton types.


```ballerina
import ballerina/io;

// The `SwitchStatus` type is a union type of two singleton types
// defined using string literals, which are simple constant expressions.
type SwitchStatus "on"|"off";

// The `shouldToggleSwitch` function has two parameters of the `SwitchStatus` type,
// restricting the arguments to be either "on" or "off". Trying to pass as an argument 
// a value that cannot be guaranteed to be either "on" or "off"  will result
// in a compile-time error.
function shouldToggleSwitch(SwitchStatus currentStatus, SwitchStatus newStatus) 
        returns boolean {
    return currentStatus != newStatus;
}

// The type of the `STATUS_OFF` constant is the singleton type containing only 
// the "off" value.
const STATUS_OFF = "off";

// The type of the `DEFAULT_CONFIG` constant is the singleton type containing only 
// an immutable mapping value with exactly two fields: a `name` field with the value 
// "default" and a `status` field with the value "off".
const DEFAULT_CONFIG = {
    name: "default",
    status: STATUS_OFF
};

public function main() {
    // The `shouldToggleSwitch` function can be called only with "on" or "off" as arguments.
    boolean b1 = shouldToggleSwitch("on", "off");
    io:println(b1);

    // The type of `arg1` is the singleton type containing only the "off" value.
    "off" arg1 = "off";

    // A constant can be used as a singleton type.
    // The type of `arg2` is also the singleton type containing only the "off" value.
    // On the left-hand side, `STATUS_OFF` is used as a type.
    // On the right-hand side, `STATUS_OFF` is used as a value.
    STATUS_OFF arg2 = STATUS_OFF;

    boolean b2 = shouldToggleSwitch(arg1, arg2);
    io:println(b2);

    // An immutable mapping value that has exactly the same fields as the
    // `DEFAULT_CONFIG` constant.
    map<json> & readonly mv1 = {
        name: "default",
        status: "off"
    };

    // An immutable mapping value that is not the same as the `DEFAULT_CONFIG`
    // value since it has "on" as the value for the `status` field.
    map<json> & readonly mv2 = {
        name: "default",
        status: "on"
    };

    // The `DEFAULT_CONFIG` constant is used as a type in the `is` check.
    // Since it is a singleton type, the `is` check will evaluate to true
    // only for an immutable value that has exactly the same fields.
    io:println(mv1 is DEFAULT_CONFIG);
    io:println(mv2 is DEFAULT_CONFIG);
}
```


Output:
$ bal run singleton_types.bal
true
false
true
false

## Related links
- [Constants](/learn/by-example/const-and-final/)
- [Enumerations](/learn/by-example/enumerations/)
- [Immutability](/learn/by-example/immutability/)


# Stream type

A stream represents a sequence of values that are generated as needed. The end of a stream is indicated with a termination value, which is error or nil. The type `stream<T,E>` is a stream of which the members of the sequence are of the type `T`, and the termination value is type `E`. `stream<T>` means `stream<T,()>`.

The stream type is a separate basic type, However like an object, it can be initialized with a `new` expression by passing an object, which implements the `next() returns record{| T value; |}|C` method where `C` is either `()`, `error` or `error?`.


```ballerina
import ballerina/io;

// Defines a class called `EvenNumberGenerator`, which implements the `next()` method.
// This will be invoked when the `next()` method of the stream gets invoked.
class EvenNumberGenerator {
    int i = 0;
    public isolated function next() returns record {|int value;|}|error? {
        self.i += 2;
        return {value: self.i};
    }
}

public function main() {
    EvenNumberGenerator evenGen = new ();

    // Creates a `stream` passing an `EvenNumberGenerator` object to the `stream` constructor.
    stream<int, error?> evenNumberStream = new (evenGen);

    var evenNumber = evenNumberStream.next();

    if (evenNumber !is error?) {
        io:println("Retrieved even number: ", evenNumber.value);
    }
}
```


Output:
$ bal run stream_type.bal
Retrieved even number: 2

## Related links
- [Create streams with query expression](/learn/by-example/create-streams-with-query)
- [Querying with streams](/learn/by-example/querying-with-streams)


# Never type

The `never` type is the type to which no value belongs.


```ballerina
import ballerina/io;

type Pair record {
    int x;
    int y;
};

Pair p = {
    x: 1,
    y: 2,
    "color": "blue"
};

// This is a record with two `x` and `y` optional fields of the `never` type.
// However, as you cannot have values of the `never` type,
// the net result is that you cannot have the `x` and `y`fields in the record.
type PairRest record { 
    never x?; 
    never y?; 
};

// The function always panics. It never returns normally.
// Therefore, the return type can be defined as `never`.
function whoops() returns never {
    panic error("whoops");
}

public function main() {
    // `xml<never>` describes the XML type that has no constituents.
    // Therefore `x` is an empty XML sequence.
    xml<never> x = xml ``;
    io:println(x);

    // The `rest` variable contains the fields in `p` other than `x` and `y`.
    var {x: _, y: _, ...rest} = p;
    // Type of `rest` is a subtype of `PairRest`.
    PairRest pairRest = rest;
    io:println(pairRest);
    // Call the function that always panics.
    whoops();
}
```


Output:
bal run never_type.bal

{"color":"blue"}
error: whoops
	at never_type:whoops(never_type.bal:25)
	   never_type:main(never_type.bal:40)

