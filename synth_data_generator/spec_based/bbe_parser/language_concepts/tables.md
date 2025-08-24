# Table

The table constructor expression looks like an array constructor. The `add` and `put` langlib functions can be used to update a table. The `put` method will update the table if there is an entry with a given key or add a new entry otherwise, while the `add` method will panic if there is an entry with the given key. The `foreach` statement will iterate over a table's rows in their order. Use `t[k]` to access a row using its key.


```ballerina
import ballerina/io;
 
type Employee record {|
   	// The key must be read-only.
   	readonly string name;
   	int salary;
|};
 
public function main() {
   	// Creates a `table` with members of the `Employee` type in which each
   	// member is uniquely identified using their `name` field.
   	table<Employee> key(name) employees = table [
   	    { name: "John", salary: 100 },
   	    { name: "Jane", salary: 200 }
   	];
	
   	// Since the key is already available, the `put` method updates the entry with the new `salary`.
   	// If the key is not available, `put` will function the same as `add`.
   	employees.put({name: "John", salary: 320});
   	io:println(employees);
	
   	// As the key is not available, the `add` method appends the new entry.
   	// If the key is available, the operation results in a panic.
   	employees.add({name: "Sam", salary: 150});
   	io:println(employees);
	
   	// Retrieves the `Employee` member with `"Fred"` as the value of the key.
   	Employee? e = employees["Fred"];
   	io:println(e is ());
	
   	// Iterates over the rows of `employees` in the specified order.
   	foreach Employee employee in employees {
   	    employee.salary += 102;
   	}
   	_ = employees.remove("John");
	
   	io:println(employees);
}
```


Output:
$ bal run table.bal
[{"name":"John","salary":320},{"name":"Jane","salary":200}]
[{"name":"John","salary":320},{"name":"Jane","salary":200},{"name":"Sam","salary":150}]
true
[{"name":"Jane","salary":302},{"name":"Sam","salary":252}]

## Related links
- [Maps](/learn/by-example/maps/)
- [Structured keys](/learn/by-example/structured-keys/)
- [Multiple key fields](/learn/by-example/multiple-key-fields/)
- [Control openness](/learn/by-example/controlling-openness/)


# Table types

A `table` is a collection of records in which each record represents a row of the `table`. Each row of the `table` is uniquely identified by a key. This key must be immutable and each row’s key is stored in its fields.
Compared to maps,
- the key is part of the value rather than being separate.
- the type of the key is not restricted to string.
- the order of the members is preserved.


```ballerina
import ballerina/io;
 
type Employee record {|
   	readonly string name;
   	int salary;
|};
 
public function main() {
   	// Creates a `table` with members of the `Employee` type in which each
   	// member is uniquely identified using their `name` field.
   	table<Employee> key(name) t1 = table [
   	    { name: "John", salary: 100 },
   	    { name: "Jane", salary: 200 }
   	];
   	io:println(t1);
	
   	// A table can be declared without a key.
   	table<Employee> t2 = table [
   	    { name: "John", salary: 100 },
   	    { name: "Jane", salary: 200 }
   	];
   	io:println(t2);
	
   	// A table can also be declared with a type parameter as the key type.
   	table<Employee> key<string> t3 = table key(name) [
   	    { name: "John", salary: 100 },
   	    { name: "Jane", salary: 200 }
   	];
   	io:println(t3);
}
```


Output:
$ bal run table_types.bal
[{"name":"John","salary":100},{"name":"Jane","salary":200}]
[{"name":"John","salary":100},{"name":"Jane","salary":200}]
[{"name":"John","salary":100},{"name":"Jane","salary":200}]

## Related links
- [Table](/learn/by-example/table/)
- [Structured keys](/learn/by-example/structured-keys/)
- [Multiple key fields](/learn/by-example/multiple-key-fields/)


# Multiple key fields

A `table` provides access to its members using a key that comes from the `readonly` fields of the member. It is a key sequence, which is used to provide keyed access to its members. The key sequence is an ordered sequence of the field names.


```ballerina
import ballerina/io;

type Employee record {
    readonly string firstName;
    readonly string lastName;
    int salary;
};

public function main() {
    // `employees` has a key sequence with the `firstName` and `lastName` fields.
    table<Employee> key(firstName, lastName) employees = table [
            {firstName: "John", lastName: "Smith", salary: 100},
            {firstName: "John", lastName: "Bloggs", salary: 200}
        ];

    // The key sequence provides keyed access to members of the `table`.
    Employee? e = employees["John", "Bloggs"];
    io:println(e);

    // `employees` has a key sequence with the `firstName` and `lastName` fields.
    table<Employee> key<[string, string]> employees2 = table key(firstName, lastName) [
            {firstName: "John", lastName: "Smith", salary: 100},
            {firstName: "John", lastName: "Bloggs", salary: 200}
        ];

    e = employees2["John", "Smith"];
    io:println(e);
}
```


Output:
$ bal run multiple_key_fields.bal
{"firstName":"John","lastName":"Bloggs","salary":200}
{"firstName":"John","lastName":"Smith","salary":100}

## Related links
- [Table](/learn/by-example/table/)
- [Structured keys](/learn/by-example/multiple-key-fields/)
- [Maps](/learn/by-example/maps/)


# Structured keys

Key fields can be structured types as long as they belong to any subtype of plain data. Plain data is a simple value, a sequence value, or a structured value where all members are plain data. The value of the key field must be immutable. The initializer of the read-only field will be constructed as immutable. When using `add`/`put`, `cloneReadOnly()` can be used to create an immutable value.


```ballerina
import ballerina/io;

type Employee record {
    readonly record {
        string first;
        string last;
    } name;
    int salary;
};

public function main() {
    //In the key field, the `name` is of the `record` type.
    table<Employee> key(name) t = table [
            {name: {first: "John", last: "Smith"}, salary: 100},
            {name: {first: "Fred", last: "Bloggs"}, salary: 200}
        ];

    Employee? e = t[{first: "Fred", last: "Bloggs"}];
    io:println(e);

    record {|string first; string last;|} n = {first: "Sam", last: "Smith"};
    // Make the key immutable using `cloneReadOnly()`.
    t.add({name: n.cloneReadOnly(), salary: 23});
    io:println(t);
}
```


Output:
$ bal run structured_keys.bal
{"name":{"first":"Fred","last":"Bloggs"},"salary":200}
[{"name":{"first":"John","last":"Smith"},"salary":100},{"name":{"first":"Fred","last":"Bloggs"},"salary":200},{"name":{"first":"Sam","last":"Smith"},"salary":23}]

## Related links
- [Table](/learn/by-example/table-syntax/)
- [Multiple key fields](/learn/by-example/multiple-key-fields/)
- [Records](/learn/by-example/records/)

