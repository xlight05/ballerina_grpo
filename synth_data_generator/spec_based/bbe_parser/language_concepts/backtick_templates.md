# Raw templates

Raw template expressions are backtick templates without a tag (such as `string` or `xml`). This is a sequence of characters interleaved with interpolations within a pair of backticks (in the form `${expression}`). The result of evaluating such a raw template is an `object:RawTemplate` object that has two fields `(readonly & string[]) strings` and `(any|error)[] insertions`. The `strings` array will have string literals in the backtick string broken at interpolations and the `insertions` array will have the resultant values of evaluating each interpolation.

If you want to control the type of the strings or the interpolations more precisely, you can define an object type that includes the `object:RawTemplate` type and override the relevant field(s) with narrower types. Then, the compiler will statically validate the values against the expected type(s).

An important use case of custom raw templates is SQL parameterized queries.


```ballerina
import ballerina/io;

function col3() returns boolean {
    return false;
}

type MyCSVRawTemplate object {
    *object:RawTemplate;
    public (string[] & readonly) strings;
    public [int, int, boolean] insertions;
};

public function main() {
    int col1 = 5;
    int col2 = 10;

    // Any value is allowed as an interpolation when defining a value of the `object:RawTemplate` type 
    // since it has `(any|error)[]` as the `insertions` type.
    object:RawTemplate rawTemplate = `${col1}, fixed_string1,  ${col2}, ${col3()}, fixed_string3`;
    io:println(rawTemplate.strings);
    io:println(rawTemplate.insertions);

    // With the custom `MyCSVRawTemplate ` raw template type, the compiler 
    // expects two integers followed by a boolean value as interpolations.
    MyCSVRawTemplate myCSVRawTemplate = `fixed_string4, ${col1}, ${col2}, fixed_string_5, ${col3()}`;
    io:println(myCSVRawTemplate.strings);
    io:println(myCSVRawTemplate.insertions);
}
```


Output:
$ bal run
["",", fixed_string1,  ",", ",", fixed_string3"]
[5,10,false]
["fixed_string4, ",", ",", fixed_string_5, ",""]
[5,10,false]

## Related links
- [String templates](https://ballerina.io/learn/by-example/string-templates/)
- [RegExp type](https://ballerina.io/learn/by-example/regexp-type/)
- [Object type inclusion](https://ballerina.io/learn/by-example/object-type-inclusion/)
- [Database Access - Simple query](https://ballerina.io/learn/by-example/mysql-query-operation/)


# String templates

A string template is a template expression that can be used to create a string literal. It consists of the `string` tag and a sequence of characters interleaved with interpolations (in the form `${expression}`). Each interpolation must be a subtype of `boolean|int|float|decimal|string`. Every character not a part of the interpolation is interpreted as is to form a sequence of string literals broken at interpolations. This means if you want to add any escape characters you must add them as interpolations (for example `${"\n"}`). Every interpolation is converted to a string using the `toString` lang lib function and concatenated with the other string literals to form a single string literal.


# XML templates

`xml` values can be constructed using an XML template expression. Phase 2 processing for `xml` template tag parses strings using  the XML 1.0 Recommendation's grammar for content (what XML allows  between a start-tag and an end-tag).

Interpolated expressions can be in content (`xml` or `string` values) or in attribute values (`string` values).


```ballerina
import ballerina/io;

string url = "https://ballerina.io";

// `xml` values can be constructed using an XML template expression.
// Attribute values can have `string` values as interpolated expressions.
xml content = xml `<a href="${url}">Ballerina</a> is an <em>exciting</em> new language!`;

// Interpolated expressions can also be in content (`xml` or `string` values).
xml p = xml `<p>${content}</p>`;

public function main() {
    io:println(content);
    io:println(p);
}
```


Output:
$ bal run xml_templates.bal
<a href="https://ballerina.io">Ballerina</a> is an <em>exciting</em> new language!
<p><a href="https://ballerina.io">Ballerina</a> is an <em>exciting</em> new language!</p>

