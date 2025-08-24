# `json` type

The `json` type can be explained as a union of the simple basic types, `string`, array of `json`, and `json` mapping. Technically, the `json` type is a union: `()|boolean|int|float|decimal|string|json[]|map<json>`. A `json` value can be converted to and from Ballerina straightforwardly except for the choice of the Ballerina numeric type. Ballerina syntax is compatible with JSON and allows null literal to be compatible with JSON.

`json` is `anydata` without `table` and `xml`. `toJson()` recursively converts `anydata` to `json`. Table values are converted to `json` arrays and `xml` values are converted to strings.


```ballerina
import ballerina/io;

type Student record {|
    int id;
    string name;
|};
 
public function main() returns error? {
    // As JSON is a union: `()|boolean|int|float|decimal|string|json[]|map<json>`,
    // the following cases are allowed.
    json n = null;
    json i = 21;
    json s = "str";
    json a = [1, 2];
    json m = {"x": n, "y": s, "z": a};
    io:println(m);
    json[] arr = [m, {"x": i}];
    io:println(arr);
 
    string rawData = "{\"id\": 2, \"name\": \"Georgy\"}";
    // Get the `json` value from the string.
    json j = check rawData.fromJsonString();
    io:println(j);
 
    // Access the fields of `j` using field access.
    string name = check j.name;
    io:println(name);
 
    // Convert the `json` into a user-defined type.
    Student student = check j.cloneWithType();
    io:println(student.id);
 
    // Convert the user-defined type to a `json`.
    j = student;
    io:println(j);
}
```


Output:
$ bal run json_type.bal
{"x":null,"y":"str","z":[1,2]}
[{"x":null,"y":"str","z":[1,2]},{"x":21}]
{"id":2,"name":"Georgy"}
Georgy
2
{"id":2,"name":"Georgy"}

## Related links
- [Access JSON elements](/learn/by-example/access-json-elements/)
- [Convert from JSON to user-defined type](/learn/by-example/convert-from-json-to-user-defined-type/)
- [Convert from user-defined type to JSON](/learn/by-example/converting-from-user-defined-type-to-json/)
- [fromJsonString](https://lib.ballerina.io/ballerina/lang.value/0.0.0#fromJsonString)
- [cloneWithType](https://lib.ballerina.io/ballerina/lang.value/0.0.0#cloneWithType)


# Access JSON elements

Ballerina defines certain types as lax types for which static typing rules are less strict. `json` is defined to be a lax type along with any `map<T>` where `T` is a lax type.
For example, field access (`.`) and optional field access (`?.`), which are generally allowed on records and objects for fields that are defined in the type descriptors, are also allowed additionally on lax types. For such operations, some of the type checkings are moved from compile time to runtime.
The best way of accessing JSON elements is to convert the `json` value to a user-defined type.

`check Expr` is treated as `check val:ensureType(Expr, s)` when the `Expr` is a subtype of JSON and the expected type is a subtype of `()|boolean|int|float|decimal|string`. `s` is a typedesc value representing the expected type.


```ballerina
import ballerina/io;
import ballerina/lang.value;
 
public function main() returns error? {
    json[] users = [
        {
            user: {
                name: {
                    firstName: "John",
                    lastname: "Smith"
                },
                age: 24
            }
        },
        null
    ];

    // Field access is allowed on the `json` typed variable. However, the return
    // type would be a union of `json` and `error`.
    json firstUserName = check users[0].user.name;
    
    // This is converted to `check value:ensureType(firstUserName.firstName, string)`.
    // As the expected type is correct, the conversion is successful.
    string firstName = check firstUserName.firstName;
    io:println("Value of first name: " + firstName);
    
    // This is same as above.
    firstName = check value:ensureType(firstUserName.firstName, string);
    io:println("Value of first name: " + firstName);
}
```

Run the example as follows.


Output:
$ bal run access_json_elements.bal
Value of first name: John
Value of first name: John

## Related links
- [JSON type](/learn/by-example/json-type)
- [Check expression](/learn/by-example/check-expression)
- [ensureType function](/learn/by-example/ensureType-function)


# Accessing optional JSON elements

If there is no prior knowledge of the availability of a particular field, optional field access (`?.`) can be used on the `json` value. If the particular field is not available, it will return `nil`.


```ballerina
import ballerina/io;

public function main() returns error? {
    json user = {
      name: {
         firstName: "John",
         lastname: "Smith"
      },
      age: 24
    };

    // Since the availability of `address` field is unknown, optional access is used
    string? address = check user?.address;

    if address is string {
      io:println("Address: " + address);
    }

    // Optional access can be used again on fields accessed with optional access
    string? firstName = check user?.name?.firstName;

    if firstName is string {
      io:println("First name: " + firstName);
    }
}
```

Run the example as follows.


Output:
$ bal run access_optional_json_elements.bal
First name: John

## Related links
- [JSON type](/learn/by-example/json-type/)
- [Check expression](/learn/by-example/check-expression/)
- [Optional fields](/learn/by-example/optional-fields/)


# Match statement with maps

Match statement can be used to match maps. Patterns on the left hand side in a match statement can have variable parts that can be captured. Useful for working directly with `json`. Match semantics are open (may have fields other than those specified in the pattern).


```ballerina
import ballerina/io;
 
function execute(json j) {
   	match j {
   	    // A `match` statement can be used to match maps.
   	    // Patterns on the left hand side in a match statement can have variable
   	    // parts that can be captured.
   	    {command: "print", amount: var x} => {
   	        if x is int {
   	            io:println("Int: ", x);
   	        }
   	    }
	
   	    _ => {
   	        io:println("invalid command");
   	    }
   	}
}
 
public function main() {
   	execute({command: "print", amount: 100, status: "pending"});
   	execute({command: "print", amount: 10});
   	execute({command: "subtract", amount: 100});
}
```


Output:
$ bal run match_statement_with_maps.bal
Int: 100
Int: 10
invalid command

## Related links
- [JSON type](/learn/by-example/json-type/)
- [Match statement](/learn/by-example/match-statement/)


# Convert from user-defined type to JSON

Conversion of a `json` value to JSON format is straightforward. Converting from an application-specific, user-defined subtype of `anydata` to `json` is also possible.

In many cases, the conversion happens automatically when the user-defined type is a subtype of JSON as well as of `anydata`. With tables, XML or records that are open to `anydata` use `toJson()` to convert `anydata` to `json`. APIs that generate JSON typically accept `anydata` and automatically apply `toJson()`.


```ballerina
import ballerina/io;
 
// Closed type.
type ClosedCoord record {|
    string name;
    [float, float] cords;
|};
 
// Open type can have additional `anydata` fields.
type OpenCoord record {
    string name;
    [float, float] cords;
};
 
public function main() {
    ClosedCoord a = {name: "Colombo", cords: [6.95, 79.84]};
    // The conversion happens automatically because `a` is a subtype of `anydata`.
    json j = a;
    io:println(j);
    
    OpenCoord b = {name: "Colombo", cords: [6.94, 79.83], "area": "03"};
    // Use `toJson()` to convert `anydata` to `json`.
    // Usually happens automatically with closed records.
    json k = b.toJson();
    io:println(k);
}
```


Output:
$ bal run converting_from_user_defined_type_to_json.bal
{"name":"Colombo","cords":[6.95,79.84]}
{"name":"Colombo","cords":[6.94,79.83],"area":"03"}

## Related links
- [JSON type](/learn/by-example/json-type/)
- [Open records](/learn/by-example/open-records/)
- [Controlling openess](/learn/by-example/controlling-openness)


# Converting from `table` and `xml` to JSON

`toJson()` recursively converts `anydata` to `json`. Table values are converted to `json` arrays and `xml` values are converted to strings.


```ballerina
import ballerina/io;
 
public function main() {
    table<record {| int id; string name;|}> users = table [{id: 1, name: "John"}, {id: 2, name: "Sam"}];
    // `users` is converted to a JSON array.
    json usersAsJson = users.toJson();
    io:println(usersAsJson is json[]);
    io:println(usersAsJson);
    
    xml book = xml `<book>The Lost World</book>`;
    // `book` is converted to a string.
    json s = book.toJson();
    io:println(s is string);
    io:println(s);
}
```


Output:
$ bal run converting_from_table_and_xml_to_json.bal 
true
[{"id":1,"name":"John"},{"id":2,"name":"Sam"}]
true
<book>The Lost World</book>

## Related links
- [JSON type](/learn/by-example/json-type)
- [toJson](https://lib.ballerina.io/ballerina/lang.value/0.0.0#toJson)


# Convert from JSON to user-defined type

The `cloneWithType()` langlib function can be used to convert a value to a user-defined type. Result recursively uses specified type as inherent type of new value. Automatically performs numeric conversions as necessary.

Every part of the value is cloned including immutable structural values. Also `fromJsonWithType()` langlib function can be used for the same purpose and it also does the reverse of conversions done by toJson.


```ballerina
import ballerina/io;

type Coord record {
    float x;
    float y;
};

type Book record {
    xml book;
    float price;
};

public function main() returns error? {
    json j = {x: 1, y: 2};
    
    // Argument is a `typedesc` value.
    // The static return type depends on the argument.
    // Even if `x` and `y` are `int` in `j` they will automatically convert to `float`
    Coord c = check j.cloneWithType(Coord);
    io:println(c.x);
    
    // Argument defaulted from the context.
    Coord d = check j.cloneWithType();
    io:println(d.x);
    
    Book book = {book: xml `<book> The Treasure Island </book>`, price: 200.0};
    
    json bookJson = book.toJson();
    io:println(bookJson);
    
    // `fromJsonWithType()` can be used to reverse conversions done by `toJson()`.
    book = check bookJson.fromJsonWithType();
    io:println(book);
    
    // Below will result in an error, because the type of the field `book` in `bookJson` is `string`.
    Book|error result = bookJson.cloneWithType();
    io:println(result);
}
```


Output:
$ bal run convert_from_json_to_user_defined_type.bal

1.0
1.0
{"book":"<book> The Treasure Island </book>","price":200.0}
{"book":`<book> The Treasure Island </book>`,"price":200.0}
error("{ballerina/lang.value}ConversionError",message="'map<json>' value cannot be converted to 'Book': 
		field 'book' in record 'Book' should be of type 'xml<(lang.xml:Element|lang.xml:Comment|lang.xml:ProcessingInstruction|lang.xml:Text)>', found '"<book> The Treasure...'")

## Related links
- [JSON type](/learn/by-example/json-type/)
- [Open records](/learn/by-example/open-records/)
- [Controlling openess](/learn/by-example/controlling-openness)
- [Check expression](/learn/by-example/check)
- [Casting JSON to user-defined type](/learn/by-example/casting-json-to-user-defined-type)


# Casting JSON to user-defined type

In order to access the field in the `json` value, the easiest way is to convert the `json` value to a user-defined type. 
The type-casting can be used to do that. However, if the cast fails, the program panics with an error. The recommended way to do this is by using langlib functions.
Casting to a user-defined type will work on mutable structure only if the inherent type (a structured value has an inherent type, which is a type descriptor that is part of the structured value's runtime value) of that structure is a subtype of the user-defined type.
Casting immutable values will work. However, it does not do numeric conversions.


```ballerina
import ballerina/io;
 
type Coord record {
    float x;
    float y;
};
 
public function main() {
    json j = {x: 1.0, y: 2.0};
    
    // Here, the inherent type of `j` is not a subtype of `Coord`. 
    // Therefore, `j` cannot be directly converted to `Coord`.
    // Use `cloneReadOnly()` to create a read-only copy of the mutable value `j`.
    // Then, the resulting immutable value can be casted successfully.
    json k = j.cloneReadOnly();
    Coord c = <Coord> k;
    
    io:println(c.x);
    io:println(c.y);
}
```


Output:
$ bal run casting_json_to_user_defined_type.bal
1.0
2.0

## Related links
- [JSON type](/learn/by-example/json-type/)
- [Open records](/learn/by-example/open-records/)
- [Control openness](/learn/by-example/controlling-openness/)
- [Anydata type](/learn/by-example/anydata-type/)
- [Converting from JSON to user defined type with langlib functions](/learn/by-example/converting-from-json-to-user-defined-type-with-langlib-functions/)
- [Check expression](/learn/by-example/check-expression/)


# Resource method typing

Resource method arguments can use user-defined types. The listener will use introspection to map the protocol format (typically JSON) to a user-defined type using `cloneWithType`. The return value, which is a subtype of anydata will be mapped from the user-defined type to the protocol format typically JSON, using `toJson`.

The API description (e.g. OpenAPI) can be generated from the Ballerina service declaration. Annotations can be used to refine the mapping between the Ballerina-declared type and wire format.


```ballerina
import ballerina/http;

type Args record {|
    decimal x;
    decimal y;
|};

type Response record {|
    decimal result;
|};

listener http:Listener ln = new (9090);

service /calc on ln {
   // Resource method arguments can use user-defined types.
   // Annotations can be used to refine the mapping between the Ballerina-declared
   // type and wire format.
   resource function post add(Args args) returns Response {
      return {result: args.x + args.y};
   }
}
```

Run the service using the `bal run` command.


Output:
$ bal run resource_method_typing.bal

Run this cURL command to invoke the resource.


Output:
$ curl http://localhost:9090/calc/add -H 'content-type: application/json' -d "{\"x\": 1.0, \"y\": 2.0}"
{"result":3.0}

## Related links
- [Casting JSON to user-defined type](/learn/by-example/casting-json-to-user-defined-type/)
- [JSON type](/learn/by-example/json-type/)
- [Service data binding](/learn/by-example/http-service-data-binding/)
- [http module](https://lib.ballerina.io/ballerina/http)


# JSON numbers

Ballerina has three numeric types; but JSON has one. The `json` type allows `int|float|decimal`. `toJsonString()` will convert `int|float|decimal` into JSON numeric syntax. `fromJsonString()` converts JSON numeric syntax into `int`, if possible, and otherwise `decimal`.

`cloneWithType()` or `ensureType()` will convert from `int` or `decimal` into the user's chosen numeric type. The net result is that you can use JSON to exchange the full range of all three Ballerina numeric types. `-0` is an edge case: it is represented as a `float`.


```ballerina
import ballerina/io;

public function main() returns error? {
    int a = 1;
    float b = 2.1;
    decimal c = 3.24;

    // The `json` type allows `int|float|decimal`.
    json[] d = [a, b, c];

    // `toJsonString()` will convert `int|float|decimal` into the JSON numeric
    // syntax.
    string e = d.toJsonString();
    io:println(e);

    // `fromJsonString()` converts JSON numeric syntax into `int`, if possible
    // and `decimal` otherwise.
    json f = check e.fromJsonString();
    io:println(f);

    json[] g = <json[]>f;
    io:println(typeof g[0]);
    io:println(typeof g[1]);
    io:println(typeof g[2]);

    // `cloneWithType()` or `ensureType()` will convert from `int` or `decimal`
    // into the user's chosen numeric type.
    float h = check g[2].ensureType();
    io:println(h);

    // `-0` is an edge case: represented as `float`.
    string i = "-0";
    io:println(typeof check i.fromJsonString());
}
```


Output:
$ bal run json_numbers.bal
[1, 2.1, 3.24]
[1,2.1,3.24]
typedesc 1
typedesc 2.1
typedesc 3.24
3.24
typedesc -0.0

## Related links
- [Casting JSON to user-defined type](/learn/by-example/casting-json-to-user-defined-type/)
- [Converting to user-defined type](/learn/by-example/converting-to-user-defined-type/)
- [JSON type](/learn/by-example/json-type/)


# JSON to Record conversion

The `data.jsondata` library provides multiple APIs to perform the conversion from JSON data in the form of a `string`, `byte[]`, `byte-block-stream`, and `json` to a Ballerina record.

For more information on the underlying module, see the [`data.jsondata` module](https://lib.ballerina.io/ballerina/data.jsondata/latest/).


```ballerina
import ballerina/data.jsondata;
import ballerina/io;

type Book record {
    string name;
    string author;
    int year;
};

json jsonContent = {
    "name": "Clean Code",
    "author": "Robert C. Martin",
    "year": 2008
};

string jsonStr = string `
{
    "name": "Clean Code",
    "author": "Robert C. Martin",
    "year": 2008
}`;

public function main() returns error? {
    // Convert the JSON value to a record type.
    Book book1 = check jsondata:parseAsType(jsonContent);
    io:println(book1);

    // Convert the JSON string to a record type.
    Book book2 = check jsondata:parseString(jsonStr);
    io:println(book2);

    byte[] jsonByteArr = jsonStr.toBytes();
    // Convert the JSON byte array to a record type.
    Book book3 = check jsondata:parseBytes(jsonByteArr);
    io:println(book3);

    stream<byte[], error?> byteBlockStream = new (new ByteBlockGenerator(jsonStr));
    // Convert the JSON byte block stream to a record type.
    Book book4 = check jsondata:parseStream(byteBlockStream);
    io:println(book4);
}

// Defines a class called `ByteBlockGenerator`, which implements the `next()` method.
// This will be invoked when the `next()` method of the stream gets invoked.
class ByteBlockGenerator {
    private int index = 0;
    private final byte[] byteArr;
    private final int arraySize;

    public function init(string data) {
        self.byteArr = data.toBytes();
        self.arraySize = self.byteArr.length();
    }

    public isolated function next() returns record {|byte[] value;|}|error? {
        if self.index >= self.arraySize {
            return;
        }
        int startIndex = self.index;
        self.index = startIndex + 4 > self.arraySize ? self.arraySize : startIndex + 3;
        return {value: self.byteArr.slice(startIndex, self.index)};
    }
}
```


Output:
$ bal run json_to_record.bal
{"name":"Clean Code","author":"Robert C. Martin","year":2008}
{"name":"Clean Code","author":"Robert C. Martin","year":2008}
{"name":"Clean Code","author":"Robert C. Martin","year":2008}
{"name":"Clean Code","author":"Robert C. Martin","year":2008}


# JSON to record conversion with projection

The `data.jsondata` library provides multiple APIs to selectively convert required fields from JSON data in the form of a `string`, `byte[]`, `byte-block-stream`, and `json` to a Ballerina record.

For more information on the underlying module, see the [`data.jsondata` module](https://lib.ballerina.io/ballerina/data.jsondata/latest/).


```ballerina
import ballerina/data.jsondata;
import ballerina/io;

// Define a closed record type to capture the required fields from the JSON content.
type Book record {|
    string name;
    string author;
|};

json jsonContent = {
    "name": "Clean Code",
    "author": "Robert C. Martin",
    "year": 2008,
    "publisher": "Prentice Hall"
};

string jsonStr = string `
{
    "name": "The Pragmatic Programmer",
    "author": "Andrew Hunt, David Thomas",
    "year": 1999,
    "publisher": "Addison-Wesley"
}`;

public function main() returns error? {
    // Based on the expected type, it selectively converts the JSON content to the record type.
    Book book = check jsondata:parseAsType(jsonContent);
    io:println(book);

    // Based on the expected type, it selectively converts the JSON string to the record type.
    Book book2 = check jsondata:parseString(jsonStr);
    io:println(book2);
}
```


Output:
$ bal run json_to_record_with_projection.bal
{"name":"Clean Code","author":"Robert C. Martin"}
{"name":"The Pragmatic Programmer","author":"Andrew Hunt, David Thomas"}


# JSONPath expressions

Ballerina supports JSONPath expressions against JSON data through [`ballerina/data.jsondata` module](https://lib.ballerina.io/ballerina/data.jsondata/latest/) module to provide a straightforward method 
for navigating the structure of JSON data.
Alternatively, Ballerina supports type based access to JSON data by language itself.


```ballerina
import ballerina/data.jsondata;
import ballerina/io;

public function main() returns error? {
    json books = [
        {
            title: "The Great Gatsby",
            author: "F. Scott Fitzgerald",
            price: 100,
            year: 1925
        },
        {
            title: "To Kill a Mockingbird",
            author: "Harper Lee",
            price: 72.5,
            year: 1960
        },
        {
            title: "1984",
            author: "George Orwell",
            price: 90,
            year: 1949
        }
    ];

    // JSONPath expression to get the list of titles in the books array.
    json titles = check jsondata:read(books, `$..title`);
    io:println(titles);

    // JSONPath expression to get the list of published years for the 
    // books that have a price value of more than 80.
    json years = check jsondata:read(books, `$..[?(@.price > 80)].year`);
    io:println(years);

    // JSONPath expression to get the total sum of the prices of the books.
    json sum = check jsondata:read(books, `$..price.sum()`);
    io:println(sum);
}
```


Output:
$ bal run jsonpath_expressions.bal
["The Great Gatsby","To Kill a Mockingbird","1984"]
[1925,1949]
262.5

## Related links
- [JSON type](/learn/by-example/json-type/)
- [Access JSON elements](/learn/by-example/access-json-elements/)

