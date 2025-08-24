# Optional fields

Fields of a `record` type can be marked as optional. These fields can be omitted when creating a value of the record type. A field `f` of record type `r` can be accessed via optional field access (e.g., `r?.f`) or member access (e.g., `r["f"]`), which will both return `()` if the field is not present in the record value.

A record that contains optional fields can be destructured. If the optional field is not available, the type of the variable becomes `nil`. The optional field value can also be removed from the record by assigning `()` to the optional field.


```ballerina
import ballerina/io;

type FullName record {
    string firstName;
    string lastName;

    // The `title` and `middleName` fields are optional.
    string title?;
    string middleName?;
};

public function main() {

    FullName name = {
        title: "Mr",
        firstName: "John",
        lastName: "Doe"
    };

    // Use the `?.` operator to access the optional field.
    io:println("Title: ", name?.title);

    // A variable of type `string?` is used to construct an optional field.
    string? middleName = name["middleName"];
    io:println("Middle name: ", middleName);

    // Remove the optional `title` field by assigning `()`.
    name.title = ();
    io:println(name.hasKey("title"));

    // When destructuring the record `name`, if the `title` field is absent,
    // then, its value becomes nil.
    var {title, firstName: _, lastName: _} = name;
    io:println(title is ());
}
```


Output:
$ bal run optional_fields.bal
Title: Mr
Middle name: 
false
true

## Related links
- [Records](/learn/by-example/records/)


# Open records

A record type that uses either the `{` and `}` delimiters or the `{|` and `|}` delimiters with a rest descriptor is considered open. Open records allow fields other than those explicitly specified. 

When the record is open due to the use of the  `{` and `}` delimiters, the expected type for any additional field is `anydata`. When the record is open due to the use of a rest descriptor, the expected type for any additional field is the type specified in the rest descriptor.

Quoted keys can be used to specify fields that are not explicitly specified in an open record type.


```ballerina
import ballerina/io;

// `Student` type allows additional fields with `anydata` values.
type Student record {
    string name;
    int age;
};

type PartTimeStudent record {|
    string name;
    int age;
    // Rest descriptor allows additional fields with `anydata` values
    // in the `PartTimeStudent` type.
    anydata...;
|};

public function main() {
    // Adds an additional `country` field to `s1`.
    Student s1 = {
        name: "John",
        age: 25,
        "country": "UK"
    };
    io:println(s1);

    // Accesses the `age` field in `s1`.
    int age = s1.age;
    io:println(age);

    // Accesses the `country` field in `s1`.
    anydata country = s1["country"];
    io:println(country);

    // Adds an additional `studyHours` field to `s2`.
    PartTimeStudent s2 = {
        name: "Anne",
        age: 23,
        "studyHours": 6
    };

    // Accesses the `studyHours` field in `s2`.
    anydata studyHours = s2["studyHours"];
    io:println(studyHours);

    // Adds an additional `credits` field to `s2`.
    s2["credits"] = 120.5;
    io:println(s2);

    // A variable of type `PartTimeStudent` can be used where a `Student` value is expected.
    Student s3 = s2;
    io:println(s3);

    // A variable of type `Student` can be used where a `map<anydata>` value is expected.
    map<anydata> s4 = s3;
    io:println(s4);
}
```


Output:
$ bal run open_records.bal
{"name":"John","age":25,"country":"UK"}
25
UK
6
{"name":"Anne","age":23,"studyHours":6,"credits":120.5}
{"name":"Anne","age":23,"studyHours":6,"credits":120.5}
{"name":"Anne","age":23,"studyHours":6,"credits":120.5}

## Related links
- [Records](/learn/by-example/records/)
- [Controlling openness](/learn/by-example/controlling-openness/)
- [Maps](/learn/by-example/maps/)
- [Anydata type](/learn/by-example/anydata-type/)


# Controlling openness

Use `record {| ... |}` to describe a record type that allows exclusively what is specified in the body. Use an open record of type `record {| T...; |}`  to allow other fields of type `T`. `map<T>` is the same as `record {| T...; |}`.


```ballerina
import ballerina/io;

type Student record {|
    string name;
    string country;
|};

type PartTimeStudent record {|
    string name;
    string country;
    // Rest descriptor of type `string` allows additional fields with `string` values.
    string...;
|};

public function main() {
    // `s1` can only have fields exclusively specified in `Student`.
    Student s1 = {name: "Anne", country: "UK"};

    // `s1` is a `map` with `string` values.
    map<string> s2 = s1;
    io:println(s2);

    // `s3` has an additional `faculty` field.
    PartTimeStudent s3 = {
        name: "Anne",
        country: "UK",
        "faculty": "Science"
    };

    // Accesses the `faculty` field in `s3`.
    string? faculty = s3["faculty"];
    io:println(faculty);

    // `s3` is a `map` with `string` values.
    map<string> s4 = s3;
    io:println(s4);
}
```


Output:
$ bal run controlling_openness.bal
{"name":"Anne","country":"UK"}
Science
{"name":"Anne","country":"UK","faculty":"Science"}

## Related links
- [Records](/learn/by-example/records/)
- [Open Records](/learn/by-example/open-records/)
- [Maps](/learn/by-example/maps/)


# Type inclusion for records

Type inclusion enables you to create a record by combining fields of other records. You can include the record type `T` in the record type descriptor of another record by using the `*T` notation. This is effectively the same as copying the fields of the included records into the including record.


```ballerina
import ballerina/io;

type Person record {|
    string name;
    int age;
|};

type Student record {|
    int studentId;
    string code;
|};

// The `PartTimeStudent` record has all the fields of `Person` and `Student`.
type PartTimeStudent record {|
    *Person;
    *Student;
    // Overrides the `code` field in `Student`.
    string:Char code;
|};

public function main() {
    PartTimeStudent student = {
        name: "Anne",
        age: 23,
        studentId: 1001,
        code: "A"
    };
    io:println(student);
}
```


Output:
$ bal run type_inclusion_for_records.bal
{"code":"A","name":"Anne","age":23,"studentId":1001}

## Related links
- [Records](/learn/by-example/records/)
- [Open Records](/learn/by-example/open-records/)
- [Default values for record fields](/learn/by-example/default-values-for-record-fields/)


# Default values for record fields

Ballerina allows default values for record fields as part of the record's type descriptor. A default value is an expression. Default values do not affect static typing. They only affect the use of type descriptors to construct records. Calling the `value:cloneWithType()` function with a record type descriptor `T` will make use of the default values in `T` if required. Similarly, using `*T` in type inclusions also copies the default values.


```ballerina
import ballerina/io;

type Student record {|
    string name;
    int age;
    // Specifies a default value for `code`.
    string code = "Admitted";
|};

type PartTimeStudent record {|
    *Student;
    int studyHours;
|};

public function main() returns error? {
    // Creates a `Student` record without explicitly specifying a value for the `code` field.
    Student s1 = {name: "Anne", age: 23};
    io:println(s1);

    json j = {name: "Anne", age: 23};
    // Calling the `value:cloneWithType()` function with `Student` will make use of the default values
    // in `Student`.
    Student s2 = check j.cloneWithType(Student);
    io:println(s2);

    // `*Student` copies the default values.
    PartTimeStudent s3 = {name: "Anne", age: 23, studyHours: 6};
    io:println(s3);
}
```


Output:
$ bal run default_values_for_record_fields.bal
{"name":"Anne","age":23,"code":"Admitted"}
{"name":"Anne","age":23,"code":"Admitted"}
{"studyHours":6,"name":"Anne","age":23,"code":"Admitted"}

## Related links
- [Records](/learn/by-example/records/)
- [Type inclusion for records](/learn/by-example/type-inclusion-for-records/)
- [Maps](/learn/by-example/maps/)

