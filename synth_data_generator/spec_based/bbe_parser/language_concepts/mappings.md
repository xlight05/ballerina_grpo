# Maps

The `map<T>` type is a mapping from strings to `T`. The map syntax is similar to JSON. Maps are mutable. `foreach` can be used to iterate over the values of the map `m`, and `m.keys()`, which returns the keys as an array of strings can be used to iterate over the keys. `m[k]` gets the entry for `k`; `nil` if missing. Use `m.get(k)` when you know that there is an entry for `k`. Two maps are equal (`==`) if they have the same set of keys and the values for each key are equal.


```ballerina
import ballerina/io;

public function main() {
    // Creates a `map` constrained by the `int` type.
    map<int> ages = {
        "Tom": 23,
        "Jack": 34
    };

    // Gets the entry for `Tom`.
    int? v = ages["Tom"];
    io:println(v);

    // As there exists an entry for `Tom`, it can be accessed using the `map:get()` method. 
    // Using `ages["Tom"]` wouldn't work here because its type would be `int?` and  not `int`.
    int age = ages.get("Tom");
    io:println(age);

    // Adds a new entry for `Anne`.
    ages["Anne"] = 19;

    // The `map:hasKey()` method checks whether the map `age` has a member with `Jack` as the key.
    if ages.hasKey("Jack") {
        // The member with the key `Jack` can be removed using `map:remove()`.
        _ = ages.remove("Jack");
    }

    // `map:keys()` returns the keys as an array of strings.
    foreach string name in ages.keys() {
        io:println(name, " : ", ages[name]);
    }
}
```


Output:
$ bal run maps.bal
23
23
Tom : 23
Anne : 19

## Related links
- [Records](/learn/by-example/records/)
- [Foreach statement](/learn/by-example/foreach-statement/)


# Records

A `record` type is a collection of specific named fields where each field has a type for its value. A field `f` of a record value `r` can be accessed with `r.f`. Records are mutable and can be constructed using a syntax similar to a map.

A `closed record` type only allows fields that are specified whereas, an `open record` type allows additional fields other than those specified. Typically, a `record` type is written using a type definition.


```ballerina
import ballerina/io;

// Defines a `closed record` type named `Student`. It only allows fields that are specified.
type Student record {|
    string name;
    int age;
|};

// Defines an `open record` type named `Employee`. It allows fields other than those specified.
type Employee record {
    string name;
    int age;
};

public function main() {
    // Creates an `open record` by specifying values for its fields.
    record {string name; int age;} person = {
        name: "Harry",
        age: 12
    };

    // Creates a record using the `Student` type definition.
    Student student = {
        name: "Harry",
        age: 12
    };

    // Creates a record using the `Employee` type definition with an additional `country` field.
    Employee employee = {
        name: "Harry",
        age: 12,
        "country": "UK"
    };

    // Accesses the `name` field in `employee`.
    string name = employee.name;
    io:println(name);

    // The two `person` & `student` records are equal since they have the same set of fields 
    // and values.
    io:println(person == student);

    // Record equality returns `false` on the following two records as `employee` has 
    // an additional field called `country`.
    io:println(person == employee);
}
```


Output:
$ bal run records.bal
Harry
true
false

## Related links
- [Open records](/learn/by-example/open-records/)
- [Controlling openness](/learn/by-example/controlling-openness/)
- [Default values for record fields](/learn/by-example/default-values-for-record-fields/)
- [Maps](/learn/by-example/maps/)


# Computed field key

Ballerina allows you to have computed values as keys in a map. This can be done by specifying the key as an expression within square brackets.
This is particularly useful when you want to define and use constants for key values.


```ballerina
import ballerina/io;

const ID = "unique-identifier";

function getStudentDetails(string studentId,
        string name,
        string org,
        string orgName) returns map<string> {
    return {
        // The `unique-identifier` value is substituted from the constant `ID` as the key.
        [ID] : studentId,
        "name": name,
        // The key computed at runtime will be the concatenation of `_` and
        // the argument passed for `org`.
        ["_" + org] : orgName
    };
}

public function main() {
    map<string> studentDetails = getStudentDetails("stu123", "John", "school", "West High");
    io:println(studentDetails);
}
```


Output:
$ bal run computed_field_key.bal
{"name":"John","unique-identifier":"stu123","_school":"West High"}

## Related links
- [Maps](/learn/by-example/maps/)

