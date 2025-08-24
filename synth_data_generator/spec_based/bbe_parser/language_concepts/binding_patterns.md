# Binding Patterns

Binding patterns make it easier to extract information, especially from structured values. The destructuring syntax allows different parts of a single structured value to be assigned to separate variables at the same time. All the variables in a binding pattern must be distinct.


```ballerina
import ballerina/io;

public function main() {
    string name;
    int age;

    // The following example uses a list binding pattern to destructure the  
    // returned list and assign it to the two variables, `name` and `age`.
    // However, other binding patterns can also be used similarly.
    [name, age] = getDetails();

    io:println(name);
    io:println(age);
}

function getDetails() returns [string, int] {
    return ["John", 30];
}
```


Output:
$ bal run binding_patterns.bal
John
30

## Related links
- [Typed binding pattern](/learn/by-example/typed-binding-pattern/)
- [Wildcard binding pattern](/learn/by-example/wildcard-binding-pattern/)
- [List binding pattern](/learn/by-example/list-binding-pattern/)
- [Mapping binding pattern](/learn/by-example/mapping-binding-pattern/)
- [Error binding pattern](/learn/by-example/error-binding-pattern/)


# Typed binding pattern

A typed binding pattern is a combination of a type and a binding pattern. It is used to create the variables occurring in the binding pattern. Use of `var` as the type means that the type is inferred. The two ways in which a typed binding pattern can be used are single use and iterative use.


```ballerina
import ballerina/io;

public function main() returns error? {

    // The type of variable `name` will be `string` and `age` will be `int`.
    [string, int] [name, age] = getDetails();
    io:println(name);
    io:println(age);

    // The type of variable `profession` will be inferred from the expression `Software Engineer`.
    var profession = "Software Engineer";
    io:println(profession);

    // In the following capture binding pattern, the value `Hello World` gets 
    // matched to the type `string`, resulting in a successful match and
    // causing the value to be assigned to the variable `greeting`.
    string greeting = "Hello World";
    io:println(greeting);

    // The inferred type of the following capture binding pattern will be `int|error`.
    var response = check int:fromString("404");
    io:println(response);
}

function getDetails() returns [string, int] {
    return ["John", 30];
}
```


Output:
$ bal run typed_binding_pattern.bal
John
30
Software Engineer
Hello World
404

## Related links
- [Binding patterns](/learn/by-example/binding-patterns/)
- [Single use of typed binding patterns](/learn/by-example/single-use-of-typed-binding/)
- [Iterative use of typed binding patterns](/learn/by-example/iterative-use-of-typed-binding/)


# Wildcard binding pattern

A wildcard binding pattern which is denoted by the `_` symbol, matches a value if the value belongs to type `any`. As long as the basic type of the value is not an `error`, it does not cause any assignment to be made to the variable. It is useful for ignoring values such as the return value of a function or values in a list.


```ballerina
public function main() {
    // Since the basic type of the value returned by `getInt()` is `int`
    // which belongs to `any` type, this will not cause an assignment.
    int _ = getInt();

    // The type of the wildcard binding pattern is  derived as `any`
    // since it results in a successful match.
    _ = 3;
}

function getInt() returns int {
    return 0;
}

```


Output:
$ bal run wildcard_binding_pattern.bal

## Related links
- [Binding patterns](/learn/by-example/binding-patterns/)


# List binding pattern

A list binding pattern binds members of a list to variables. It can contain more than one binding pattern. The list binding pattern can be employed with both tuples and arrays.


```ballerina
import ballerina/io;

public function main() {

    // This will create 2 variables named `id` and `firstname` with the types
    // `int` and `string`. The string value `"Doe"` returned from `getDetails()` 
    // is ignored using `_`.
    [int, [string, string]] [id, [firstname, _]] = getDetails();

    io:println(id);
    io:println(firstname);
}

function getDetails() returns [int, [string, string]] {
    return [1234, ["John", "Doe"]];
}
```


Output:
$ bal run list_binding_pattern.bal
1234
John

## Related links
- [Rest binding pattern in list binding pattern](/learn/by-example/rest-binding-pattern-in-list-binding-pattern/)
- [Binding patterns](/learn/by-example/binding-patterns/)
- [Arrays](/learn/by-example/arrays/)
- [Tuples](/learn/by-example/tuples/)


# Rest binding pattern in list binding pattern

If the number of binding patterns is less than the members in the list value, the rest binding pattern (`...r`) can be used to create a new list value consisting of the members that are not bound.


```ballerina
import ballerina/io;

public function main() {

    float[4] [first, second, ...others] = getScores();

    // The first two values returned by `getScores()` will be bound to the 
    // variables `first` and `second` which will be of `float` type.
    io:println(first);
    io:println(second);

    // The rest of the values will be bound to `others`, which will be of `float[]` type.
    io:println(others);
}

function getScores() returns float[4] {
    return [1.2, 2.3, 3.4, 4.5];
}
```


Output:
$ bal run rest_binding_pattern_in_list_binding_pattern.bal
1.2
2.3
[3.4,4.5]

## Related links
- [List binding pattern](/learn/by-example/list-binding-pattern/)
- [Binding patterns](/learn/by-example/binding-patterns/)
- [Rest type in tuples](/learn/by-example/rest-type-in-tuples/)
  


# Mapping binding pattern

A mapping binding pattern matches a mapping value with its fields. A `record` type will be assigned to the mapping binding pattern if it successfully matches the value. Both the `map` and `record` types can be used in mapping binding patterns. Record destructuring in binding patterns can be used to refer to existing variables as a record, destructure the given value on the right-hand side, and assign the values to each individual variable of the record during the runtime. These binding patterns are especially helpful when dealing with queries and are useful when destructuring JSON values.


```ballerina
import ballerina/io;

type Person record {|
    int id;
    string fname;
    string lname;
|};

public function main() {
    // `_` is used to ignore the value of the `id` field.
    // The values of the `fname` and `lname` fields are bound to the `firstName` and
    // `lastName` variable names.
    Person {id: _, fname: firstName, lname: lastName} = getPerson();
    io:println(firstName + " " + lastName);

    // The `fname` and `lname` fields do not have explicitly defined variable names.
    // `{fname, lname}` is the same as `{fname: fname, lname: lname}`.
    // The `id` field is ignored as it is not bound to a variable.
    Person {fname, lname} = getPerson();
    io:println(fname + " " + lname);

    string givenName;
    string surname;

    // This destructures and assigns the values of the fields in the destructed record
    // to the variable references.
    // The values of the `fname` and `lname` fields are assigned to the `givenName` and
    // `surname` variables.
    {fname: givenName, lname: surname} = getPerson();
    io:println(givenName + " " + surname);
}

function getPerson() returns Person {
    Person person = {id: 1001, fname: "Anne", lname: "Frank"};
    return person;
}
```


Output:
$ bal run mapping_binding_pattern.bal
Anne Frank
Anne Frank
Anne Frank

## Related links
- [Binding patterns](/learn/by-example/binding-patterns/)
- [Typed binding pattern](/learn/by-example/typed-binding-pattern/)
- [Rest binding pattern in mapping binding pattern](/learn/by-example/rest-binding-pattern-in-mapping-binding-pattern/)


# Rest binding pattern in mapping binding pattern

You can use the rest binding pattern (`...r`) to bind the fields that are not explicitly bound in the mapping binding pattern. The type of the rest binding will be a `record` holding the fields that have not been matched.


```ballerina
import ballerina/io;

type Person record {
    int id;
    string fname;
    string lname;
};

public function main() {
    // The value of the `id` field is ignored using `_`.
    // The value of the `fname` field is matched with the `firstName` variable.
    // `...otherDetails` is a rest parameter. The remaining fields that have not been matched
    // are matched with `...otherDetails`.
    Person {id: _, fname: firstName, ...otherDetails} = getPerson();
    io:println(firstName);

    // The type of `otherDetails` is a `record` holding the remaining fields.
    record {|string lname; anydata...;|} details = otherDetails;
    io:println(details);

    string fname;
    record {|string lname; anydata...;|} otherInfo;

    // The values of the fields in the destructed record are assigned to the variable references.
    // The value of the `fname` field is assigned to the `fname` variable.
    // The remaining field values that have not been matched are assigned to `...otherInfo`.
    {fname, ...otherInfo} = getPerson();
    io:println(fname);
    io:println(otherInfo);
}

function getPerson() returns Person {
    Person person = {id: 1001, fname: "Anne", lname: "Frank", "age": 24, "country": "UK"};
    return person;
}
```


Output:
$ bal rest_binding_pattern_in_mapping_binding_pattern.bal
Anne
{"lname":"Frank","age":24,"country":"UK"}
Anne
{"lname":"Frank","id":1001,"age":24,"country":"UK"}

## Related links
- [Binding patterns](/learn/by-example/binding-patterns/)
- [Typed binding pattern](/learn/by-example/typed-binding-pattern/)
- [Mapping binding pattern](/learn/by-example/mapping-binding-pattern/)


# Error binding pattern

An error binding pattern matches the different elements of an error value such as the error message, error cause, and error detail mapping. It can also be used to destructure the reason, cause, and detail mapping values from an error value, and assign them to the existing variable references.


```ballerina
import ballerina/io;

type SampleErrorData record {|
    int code;
    string reason;
|};

type SampleError error<SampleErrorData>;

public function main() {
    // The value of the error message is ignored by using `_`.
    // The value of the error cause is set to the `cause` variable.
    // The values in the error detail mapping is set to the `code` and `reason` variables.
    var error(_, cause, code = code, reason = reason) = getSampleError();
    io:println("Cause: ", cause);
    io:println("Info: ", code);
    io:println("Fatal: ", reason);

    // The values in the cause and detail mapping are ignored in this binding.
    SampleError error(message2) = getSampleError();
    io:println("Message: ", message2);

    error? errorCause;
    int errorCode;

    // The error value is destructured and assigned to the variable references.
    // The values of the error cause and `code` are assigned to the `errorCause` and `errorCode` variables.
    // The error message and the `reason` field in the detail mapping are ignored.
    error(_, errorCause, code = errorCode) = getSampleError();
    io:println("Cause: ", errorCause);
    io:println("Code: ", errorCode);
}

function getSampleError() returns SampleError {
    return error("Transaction Failure", error("Database Error"), code = 20,
                            reason = "deadlock condition");
}
```


Output:
$ bal run error_binding_pattern.bal
Cause: error("Database Error")
Info: 20
Fatal: deadlock condition
Message: Transaction Failure
Cause: error("Database Error")
Code: 20

## Related links
- [Binding patterns](/learn/by-example/binding-patterns/)
- [Typed binding pattern](/learn/by-example/typed-binding-pattern/)
- [Rest binding pattern in error binding pattern](/learn/by-example/rest-binding-pattern-in-error-binding-pattern/)


# Rest binding pattern in error binding pattern

You can use the rest binding pattern (`...r`) to bind the detail mappings that are not explicitly bound in the error binding pattern. The type of the rest binding will be a `map` holding the fields that have not been matched.


```ballerina
import ballerina/io;

type SampleErrorData record {|
    int code;
    string reason;
|};

type SampleError error<SampleErrorData>;

public function main() {
    // The detail mapping can be destructured using a rest parameter.
    // `details` is of type `map<string|boolean>` having the `code` and `reason` fields.
    var error(message, ...details) = getSampleError();
    io:println("Message: ", message);

    map<int|string> detailsMap = details;
    io:println("Details: ", detailsMap);

    // Here, the `...filteredDetails` rest parameter contains only the detail fields
    // that are not matched.
    var error(_, code = code, ...filteredDetails) = getSampleError();
    io:println("Code: ", code);
    io:println("Filtered Details: ", filteredDetails);

    map<int|string> moreDetails;

    // The detail mapping can be destructured into a `map<int|string>` typed variable
    // by using a rest parameter.
    error(_, ...moreDetails) = getSampleError();
    io:println("All Details: ", moreDetails);
}

function getSampleError() returns SampleError {
    return error("Transaction Failure", error("Database Error"), code = 20,
                            reason = "deadlock condition");
}
```


Output:
$ bal run rest_binding_pattern_in_error_binding_pattern.bal
Message: Transaction Failure
Details: {"code":20,"reason":"deadlock condition"}
Code: 20
Filtered Details: {"reason":"deadlock condition"}
All Details: {"code":20,"reason":"deadlock condition"}

## Related links
- [Binding Patterns](/learn/by-example/binding-patterns/)
- [Typed Binding Pattern](/learn/by-example/typed-binding-pattern/)
- [Error Binding Pattern](/learn/by-example/error-binding-pattern/)


# Single use of typed binding patterns

The single use of typed binding patterns is usually followed by an `=` operator.


```ballerina
import ballerina/io;

type Person record {
    int id;
    string fname;
    string lname;
};

public function main() {
    // A typed list binding followed by `=` in which the values of the list members are bound to
    // the `name` and `age` variables in the binding.
    [string, int] [name, age] = getPersonInfo();
    io:println(name, " ", age);

    // The same can be written using `var`.
    var [personName, personAge] = getPersonInfo();
    io:println(personName, " ", personAge);

    // Other binding patterns can also be used as such.
    // Here, a typed mapping binding is followed by `=` in which the values of the record fields
    // are bound to the `id`, `fname`, and `lname` variables of the binding.
    Person {id, fname, lname} = getPerson();
    io:println(id, " ", fname, " ", lname);
}

function getPersonInfo() returns [string, int] {
    return ["John", 30];
}

function getPerson() returns Person {
    return {id: 1001, fname: "Anne", lname: "Frank"};
}
```


Output:
$ bal run single_use_of_typed_binding.bal
John 30
John 30
1001 Anne Frank

## Related links
- [Binding patterns](/learn/by-example/binding-patterns/)
- [Typed binding pattern](/learn/by-example/typed-binding-pattern/)
- [Single use with on fail clause](/learn/by-example/single-use-with-on-fail-clause/)
- [Iterative use of typed binding patterns](/learn/by-example/iterative-use-of-typed-binding/)


# Single use of typed binding patterns with `on fail` clause

The only exception where the single use is not followed by an `=` operator is when it is used with an `on fail` clause.


```ballerina
import ballerina/io;

public function main() {
   do {
       _ = check int:fromString("Hello");
       // A typed capture binding pattern is used with an `on fail` clause.
       // It matches the associated error value in the clause and binds the value
       // to the `err` variable.
   } on fail error err {
       io:println(err.message());
   }
}
```


Output:
$ bal run single_use_with_on_fail_clause.bal
{ballerina/lang.int}NumberParsingError

## Related links
- [Binding patterns](/learn/by-example/binding-patterns/)
- [Typed binding pattern](/learn/by-example/typed-binding-pattern/)
- [Single use of typed binding patterns](/learn/by-example/single-use-of-typed-binding/)
- [Iterative use of typed binding patterns](/learn/by-example/iterative-use-of-typed-binding/)


# Iterative use of typed binding patterns

The iterative use is always followed by the `in` keyword. In this approach, an iterator gets created as a result of evaluating an expression, and the typed binding pattern is matched against each value returned by the iterator. The `in` keyword can be used with the `foreach` statement, `from` clause, and `join` clause in query expressions, and with the `let` expression.


```ballerina
import ballerina/io;

type Person record {|
    int id;
    string fname;
    string lname;
|};

public function main() {
    int sum = 0;
    string names = "";
    [string, int][] personInfoList = getPersonInfo();
    Person[] personList = getPersonList();

    // The values in the `personInfoList` is bound to the `[name, age]` list binding for each iteration.
    foreach [string, int] [name, age] in personInfoList {
        names += " " + name;
        sum += age;
    }
    io:println("Average age of", names, ": ", sum / 3);

    // The mapping binding pattern used in the `from` clause binds the record fields with the
    // specified variable names for every value in the `personList`.
    var personInfo = from var {id: personId, fname: firstName, lname: lastName} in personList
        select {
            id: personId,
            name: firstName + " " + lastName
        };
    io:println(personInfo);
}

function getPersonInfo() returns [string, int][] {
    return [["John", 30], ["Anne", 24], ["Mike", 21]];
}

function getPersonList() returns Person[] {
    return [{id: 1001, fname: "Anne", lname: "Frank"}, {id: 1002, fname: "John", lname: "Hardy"}];
}
```


Output:
$ bal run iterative_use_of_typed_binding.bal
Average age of John Anne Mike: 25
[{"id":1001,"name":"Anne Frank"},{"id":1002,"name":"John Hardy"}]

## Related links
- [Binding patterns](/learn/by-example/binding-patterns/)
- [Typed binding pattern](/learn/by-example/typed-binding-pattern/)
- [Single use of typed binding patterns](/learn/by-example/single-use-of-typed-binding/)
- [Query expressions](/learn/by-example/query-expressions/)
- [Foreach statement](/learn/by-example/foreach-statement/)


# List binding pattern in match statement

List binding patterns can be used in a match statement to bind parts of successfully matched list items to variables. The rest binding pattern (`...r`) can be used in the list binding pattern to bind the list items that are not explicitly bound in the mapping binding pattern.


```ballerina
import ballerina/io;

function matchCommand(any commands) {
    match commands {
        var [show] => {
            io:println(show);
        }
        // The list binding pattern below binds lists that contain three list items
        // where the third element in the list is the boolean value `true`.
        var [remove, all, isDir] if isDir is true => {
            io:println(remove, " directories ", all);
        }
        // The list binding pattern below binds lists that contain three list items.
        var [remove, all, _] => {
            io:println(remove, " files ", all);
        }
        // The list binding pattern below binds lists that contain two list items,
        // in which the second list item is also a list of two items.
        var [copy, [file1, file2]] => {
            io:println(copy, " ", file1, " into ", file2);
        }
        _ => {
            io:println("Unrecognized command.");
        }
    }
}


public function main() {
    matchCommand(["Show"]);
    matchCommand(["Remove", "*", true]);
    matchCommand(["Remove", "f.txt", false]);
    matchCommand(["Copy", ["a.bal", "b.bal"]]);
    matchCommand(1);
}
```


Output:
$ bal run list_binding_pattern_in_match_statement.bal
Show
Remove directories *
Remove files f.txt
Copy a.bal into b.bal
Unrecognized command.

## Related links
- [List binding pattern](/learn/by-example/list-binding-pattern/)
- [Rest binding pattern in list binding pattern](/learn/by-example/rest-binding-pattern-in-list-binding-pattern/)
- [Binding patterns](/learn/by-example/binding-patterns/)
- [Match statement](/learn/by-example/match-statement/)


# Mapping binding pattern in match statement

Mapping binding patterns can be used in a match statement to bind parts of successfully matched mapping values to variables. The rest binding pattern (`...r`) can be used in the mapping binding pattern to bind mapping fields that are not explicitly bound in the binding pattern. This is particularly useful when working with open records.


```ballerina
import ballerina/io;

type Time record {
    int hours;
    int minutes;
};

type Day record {
    Time t;
};

function matchTime1(Time pair) {
    match pair {
        // The binding pattern below matches the mappings that contain at least the fields with 
        // the `hours` and `seconds` keys. The values of these fields can be accessed via the 
        // `hours` and `seconds` variables within this block.
        var {hours, minutes} => {
            io:println(hours, ", ", minutes);
        }
    }
}

function matchTime2(Time time) {
    match time {
        // The binding pattern below  has a rest binding pattern to capture the additional 
        // fields that may be specified in the open record value assigned to the `time` variable.
        // Type of the `rest` variable can be considered a map of `anydata`. However, it cannot 
        // contain the `hours` or `minutes` keys.
        var {hours, minutes, ...rest} => {
            io:println(hours, ", ", minutes, ", ", rest);
        }
    }
}

function matchTime3(Day day) {
    match day {
        // The pattern below matches a mapping that has a field with the `t`key
        // and a value, which is another mapping that contains at least the fields 
        // with the `hours` and `minutes` keys.
        var {t: {hours, minutes}} => {
            io:println(hours, ", ", minutes);
        }
    }
}

function matchTime4(Time time) {
    match time {
        // The binding pattern below has a rest binding pattern to capture the additional 
        // fields that may be specified in the open record value assigned to the `time` variable.
        // The condition here checks whether the open record has the field `meridiem`.
        var {hours, minutes, ...rest}
                if rest["meridiem"] !is () && rest["meridiem"] == "PM" => {
            io:println(hours + 12, ", ", minutes);
        }
        _ => {
            io:println(time.hours, ", ", time.minutes);
        }
    }
}

public function main() {
    Time time = {hours: 3, minutes: 20, "seconds": 40, "milli-seconds": 500};
    matchTime1(time);
    matchTime2(time);

    Day day = {t: time};
    matchTime3(day);

    Time time2 = {hours: 11, minutes: 21, "seconds": 52, "meridiem": "PM"};
    matchTime4(time2);
    matchTime4(time);
}
```


Output:
$ bal run mapping_binding_pattern_in_match_statement.bal
3, 20
3, 20, {"seconds":40,"milli-seconds":500}
3, 20
23, 21
3, 20

## Related links
- [Rest Binding Pattern in Mapping Binding Pattern](/learn/by-example/rest-binding-pattern-in-mapping-binding-pattern/)
- [Mapping binding pattern](/learn/by-example/mapping-binding-pattern/)
- [Binding Patterns](/learn/by-example/binding-patterns/)
- [Match Statement](/learn/by-example/match-statement/)


# Error binding pattern in match statement

Error binding patterns can be used in a match statement to bind parts of a successful match of an error value to variables. You can use the rest binding pattern (`...r`) in the error binding pattern of a match statement to bind the detail mapping fields that are not explicitly bound in the binding pattern.


```ballerina
import ballerina/io;

type DatabaseErrorDetail record {|
    int code;
    string reason;
|};

type NetworkErrorDetail record {|
    string 'type;
    string phase;
    int elapsedTime;
|};

type DatabaseError error<DatabaseErrorDetail>;

type NetworkError error<NetworkErrorDetail>;

const ERROR = "Generic Error";

function errorMatch(error e) {
    match e {
        // This error binding pattern matches a `DatabaseError` type error value and
        // binds its `code` detail mapping to the `code` variable.
        var error DatabaseError(code = code) => {
            io:println("Matched DatabaseError with code:", code);
        }
        // This error binding pattern matches an error value with an `ERROR` error message and
        // binds its `code` detail mapping to the `code` variable.
        var error(ERROR, code = code) => {
            io:println("Matched Generic Error with message:", ERROR, " and code:", code);
        }
        // This error binding pattern matches the value of the error message in an error with the `message`
        // variable, the value of the `type` field in the detail mapping is matched with the `errorType` variable, and
        // the `...otherDetails` rest parameter is matched with the remaining detail fields.
        var error(message, 'type = errorType, ...otherDetails) => {
            io:println("Matched NetworkError with message:", message, ", type:", errorType, ", phase:",
                    otherDetails["phase"], " and elapsedTime:", otherDetails["elapsedTime"]);
        }
    }
}

public function main() {
    error e1 = error("Generic Error", code = 20);
    DatabaseError e2 = error("Database Error", code = 2, reason = "connection failure");
    NetworkError e3 = error NetworkError("Bad Request", 'type = "http error", phase = "application",
                                    elapsedTime = 338);
    errorMatch(e1);
    errorMatch(e2);
    errorMatch(e3);
}
```


Output:
$ bal run error_binding_pattern_in_match_statement.bal
Matched Generic Error with message:Generic Error and code:20
Matched DatabaseError with code:2
Matched NetworkError with message:Bad Request, type:http error, phase:application and elapsedTime:338

## Related links
- [Match statement](/learn/by-example/match-statement/)
- [Error binding pattern](/learn/by-example/error-binding-pattern/)

