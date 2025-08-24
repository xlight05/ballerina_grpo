# XML data model

An `xml` value is a sequence representing the parsed content of an XML element. An `xml` value has four kinds of items.

- The element, processing instruction, and comment singletons correspond directly to the items in the XML information set
- The text item corresponds to one or more character information items

An XML document is an `xml` sequence with only one `element` and no `text`. An `element` item is mutable and consists of:

- `name`: type `string`
- `attributes`: type `map<string>`
- `children`: type `xml`

A `text` item is immutable.

- it has no identity: `==` is the same as `===`
- consecutive `text` items never occur in an `xml` value: they are always merged


```ballerina
import ballerina/io;

public function main() returns error? {
    // An XML element. There can be only one root element.
    xml x1 = xml `<book>The Lost World</book>`;
    io:println(x1);

    // An XML processing instruction.
    xml x2 = xml `<?target data?>`;
    io:println(x2);

    // An XML comment.
    xml x3 = xml `<!--I am a comment-->`;
    io:println(x3);

    // An XML text.
    xml x4 = xml `Hello, world!`;
    io:println(x4);

    // `xml:createText` can be used to convert a string to `xmlText`.
    string hello = "Hello";
    string world = "World";
    xml:Text xmlString = xml:createText(hello + " " + world);
    io:println(xmlString);

    // Creates an XML value.
    xml xmlValue = xml `<name>Sherlock Holmes</name>
                        <details>
                          <author>Sir Arthur Conan Doyle</author>
                          <language>English</language>
                        </details>`;

    // `x[i]` or `x.get(i)` gives the `i`-th item.
    io:println(xmlValue[0]);

    // `x.id` accesses a required attribute named `id`. The result is an `error` if there is no such
    // attribute or if `x` is not a singleton.
    xml xmlHello = xml `<para id="greeting">Hello</para>`;
    string id = check xmlHello.id;
    io:println(id);

    // `x?.id` accesses an optional attribute named `id`. The result is `()` if there is no such
    // attribute.
    string? name = check xmlHello?.name;
    io:println(name);

    xml xmlItems = xml
        `<items>
            <!--Contents-->
            <book>
                <name>A Study in Scarlet</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book>
            <planner>Daily Planner<kind>day</kind><pages>365</pages></planner>
            <book>
                <name>The Sign of Four</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book>
            <pen><kind>marker</kind><color>blue</color></pen>
        </items>`;

    // `x.<items>` - retrieves every element in `x` named `items`.
    xml items = xmlItems.<items>;
    io:println(items);

}
```


Output:
$ bal run xml_data_model.bal
<book>The Lost World</book>
<?target data?>
<!--I am a comment-->
Hello, world!
Hello World
<name>Sherlock Holmes</name>
greeting

<items>
            <!--Contents-->
            <book>
                <name>A Study in Scarlet</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book>
            <planner>Daily Planner<kind>day</kind><pages>365</pages></planner>
            <book>
                <name>The Sign of Four</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book>
            <pen><kind>marker</kind><color>blue</color></pen>
        </items>

## Related links
- [XML operations](/learn/by-example/xml-operations/)
- [`lang.xml` - Module documentation](https://lib.ballerina.io/ballerina/lang.xml/latest/)


# XML operations

In XML, It is possible to perform concatenation and deep equals checks.


```ballerina
import ballerina/io;

public function main() {
    xml x1 = xml `<name>Sherlock Holmes</name>`;
    xml:Element x2 = 
        xml `<details>
                <author>Sir Arthur Conan Doyle</author>
                <language>English</language>
            </details>`;

    //   '+' or `x1.concat(x2)` can be used for concatenation.
    xml x3 = x1 + x2;
    io:println(x3);

    xml x4 = xml `<name>Sherlock Holmes</name>
                    <details>
                        <author>Sir Arthur Conan Doyle</author>
                        <language>English</language>
                    </details>`;

    // `==` does a deep equality check.
    boolean eq = x3 == x4;
    io:println(eq);

}
```


Output:
$ bal run xml_operations.bal
<name>Sherlock Holmes</name><details>
                <author>Sir Arthur Conan Doyle</author>
                <language>English</language>
            </details>
false

## Related links
- [XML data model](/learn/by-example/xml-data-model/)
- [`lang.xml` - Module documentation](https://lib.ballerina.io/ballerina/lang.xml/latest/)


# XML iteration

The `foreach` statement and `.forEach()` function available in the `lang.xml` library iterate the XML over each item.


```ballerina
import ballerina/io;

public function main() {
    xml x1 = xml `<name>Sherlock Holmes</name>
                    <details>
                      <author>Sir Arthur Conan Doyle</author>
                      <language>English</language>
                    </details>`;

    // `foreach` iterates over each item.
    foreach var item in x1 {
        io:println(item);
    }

    // The `forEach()` function available in the `lang.xml` library iterates over each item.
    x1.forEach((e) => io:println(e));
}
```


Output:
$ bal run xml_iteration.bal
<name>Sherlock Holmes</name>


<details>
                      <author>Sir Arthur Conan Doyle</author>
                      <language>English</language>
                    </details>
<name>Sherlock Holmes</name>


<details>
                      <author>Sir Arthur Conan Doyle</author>
                      <language>English</language>
                    </details>

## Related links
- [XML data model](/learn/by-example/xml-data-model/)
- [XML operations](/learn/by-example/xml-operations/)
- [Foreach statement](/learn/by-example/foreach-statement/)
- [`lang.xml` - Module documentation](https://lib.ballerina.io/ballerina/lang.xml/latest/)


# XML access

It is possible to access elements in XML.

- `x[i]` gives the `i`-th item (empty sequence if none).

- `x.id` accesses the required attribute named `id`: the result is an error if there is no such attribute or if `x` is not a singleton.

- `x?.id` accesses an optional attribute named `id`: the result is `()` if there is no such attribute. 

The `lang.xml` langlib provides the other operations.


```ballerina
import ballerina/io;

public function main() returns error? {
    xml x1 = xml `<name>Sherlock Holmes</name>
                  <details>
                    <author>Sir Arthur Conan Doyle</author>
                    <language>English</language>
                  </details>`;

    // `x[i]` or `x.get(i)` gives the `i`-th item.
    io:println(x1[0]);

    // `x.id` accesses a required attribute named `id`: the result is an `error` if there is no such
    // attribute or if `x` is not a singleton.
    xml x2 = xml `<para id="greeting">Hello</para>`;
    string id = check x2.id;
    io:println(id);

    // `x?.id` accesses an optional attribute named `id`: the result is `()` if there is no such
    // attribute.
    string? name = check x2?.name;

    // The following nil check returns true since the attribute `name` does not exist in the `x2`.
    io:println(name is ());

}
```


Output:
$ bal run xml_access.bal
<name>Sherlock Holmes</name>
greeting
true

## Related links
- [XML data model](/learn/by-example/xml-data-model/)
- [XML operations](/learn/by-example/xml-operations/)
- [`lang.xml` - Module documentation](https://lib.ballerina.io/ballerina/lang.xml/latest/)


# XML mutation

It is possible to mutate XML elements using functions available in the `lang.xml`.


```ballerina
import ballerina/io;

public function main() {
    xml:Element x1 = xml `<details>
                            <author>Sir Arthur Conan Doyle</author>
                            <language>English</language>
                        </details>`;

    // Sets the children of an XML element.
    // This panics if it would result in the element structure becoming cyclic.
    x1.setChildren(xml `<language>French</language>`);
    io:println(x1);

    // Changes the name of an XML element.
    x1.setName("updatedDetails");
    io:println(x1);
}
```


Output:
$ bal run xml_mutation.bal
<details><language>French</language></details>
<updatedDetails><language>French</language></updatedDetails>

## Related links
- [XML data model](/learn/by-example/xml-data-model/)
- [XML operations](/learn/by-example/xml-operations/)
- [`lang.xml` - Module documentation](https://lib.ballerina.io/ballerina/lang.xml/latest/)


# XML subtyping

- An `xml` value belongs to `xml:Element` if it consists of just an element item. Similarly for `xml:Comment` and `xml:ProcessingInstruction`. 
- An `xml` value belongs to `xml:Text` if it consists of a text item or is  empty.
- An `xml` value belongs to the type `xml<T>` if each of its members belong to `T`.

Functions in `lang.xml` use this to provide safe and convenient typing.

For example, `x.elements()` returns element items in `x` as type  `xml<xml:Element>` and `e.getName()` and `e.setNam ()` are defined when `e` has type `xml:Element`.


```ballerina
import ballerina/io;

public function main() {
    // An `xml` value belongs to an `xml:Element` if it consists of just an element item.
    xml:Element firstElement = xml `<p>Hello</p>`;

    // Similarly, a value belongs to the `xml:Comment` or `xml:ProcessingInstruction` if it
    // consists of just a comment item or a processing instruction item.
    xml:Comment comment = xml `<!--This is a comment-->`;
    io:println(comment);

    xml:ProcessingInstruction procInst = xml `<?target data?>`;
    io:println(procInst);

    // An `xml` value belongs to the `xml:Text` if it consists of only a text item or is empty.
    xml:Text empty = xml ``;
    io:println(empty);
    xml:Text text = xml `Hello World`;
    io:println(text);

    string hello = "Hello";
    string world = "World";

    // `xml:createText` can be used to convert a string to `xmlText`.
    xml:Text xmlString = xml:createText(hello + " " + world);
    io:println(xmlString);

    xml:Element secondElement = xml `<q>World</q>`;

    // Concatenating multiple items results in a sequence of items (`xml<T>`).
    // The concatenation below will result in a sequence of XML elements (`xml<xml:Element>`).
    xml resultElement = firstElement + secondElement;
    io:println(resultElement is xml<xml:Element>);

    xml xmlHelloWorld = xml `<p>hello</p>World`;

    // An `xml` value belongs to the `xml<T>` type if each of its members belongs to type `T`.
    io:println(xmlHelloWorld is xml<xml:Element>);

    io:println(resultElement);
    rename(resultElement, "q", "r");
    io:println(resultElement);
}

// Functions in `lang.xml` use subtyping to provide safe and convenient typing.
// For example, `x.elements()` returns element items in `x` as type
// `xml<xml:Element>` and `e.getName()` and `e.setName()` are defined when
// `e` has type `xml:Element`.
function rename(xml x, string oldName, string newName) {
    foreach xml:Element e in x.elements() {
        if e.getName() == oldName {
            e.setName(newName);
        }
        rename(e.getChildren(), oldName, newName);
    }
}
```


Output:
$ bal run xml_subtyping.bal
<!--This is a comment-->
<?target data?>

Hello World
Hello World
true
false
<p>Hello</p><q>World</q>
<p>Hello</p><r>World</r>

## Related links
- [XML data model](/learn/by-example/xml-data-model/)
- [XML operations](/learn/by-example/xml-operations/)
- [`lang.xml` - Module documentation](https://lib.ballerina.io/ballerina/lang.xml/latest/)


# XML navigation 

XML navigation expressions allow for convenient navigation of XML element structure, in a similar way to XPath.


```ballerina
import ballerina/io;

public function main() {
    xml x = xml 
        `<items>
            <!--Contents-->
            <book>
                <name>A Study in Scarlet</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book>
            <planner>Daily Planner<kind>day</kind><pages>365</pages></planner>
            <book>
                <name>The Sign of Four</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book>
            <pen><kind>marker</kind><color>blue</color></pen>
        </items>`;

    // `x.<items>` - retrieves every element in `x` named `items`.
    xml a = x.<items>;
    io:println(a);

    // `x/*` - for every element `e` in `x`, retrieves the children of `e`.
    xml b = x/*;
    io:println(b);

    // `x/<planner>` - for every element `e` in `x`, retrieves every element named `planner` 
    // in the children of `e`.
    xml c = x/<planner>;
    io:println(c);

    // `x/<planner|pen>` - for every element `e` in `x`, retrieves every element named 
    // `planner` or `pen` in the children of `e`.
    xml d = x/<planner|pen>;
    io:println(d);

    // `x/<*>` - for every element `e` in `x`, retrieves every element in the children of `e`.
    xml e = x/<*>;
    io:println(e);

    // `x/**/<name>` - for every element `e` in `x`, retrieves every element named `name` in
    // the descendants of `e`.
    xml f = x/**/<name>;
    io:println(f);

    // `x/<book>[0]` - for every element `e` in `x`, retrieves the first element named `book` in
    // the children of `e`.
    xml g = x/<book>[0];
    io:println(g);
}
```


Output:
$ bal run xml_navigation.bal
<items>
            <!--Contents-->
            <book>
                <name>A Study in Scarlet</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book>
            <planner>Daily Planner<kind>day</kind><pages>365</pages></planner>
            <book>
                <name>The Sign of Four</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book>
            <pen><kind>marker</kind><color>blue</color></pen>
        </items>

            <!--Contents-->
            <book>
                <name>A Study in Scarlet</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book>
            <planner>Daily Planner<kind>day</kind><pages>365</pages></planner>
            <book>
                <name>The Sign of Four</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book>
            <pen><kind>marker</kind><color>blue</color></pen>
        
<planner>Daily Planner<kind>day</kind><pages>365</pages></planner>
<planner>Daily Planner<kind>day</kind><pages>365</pages></planner><pen><kind>marker</kind><color>blue</color></pen>
<book>
                <name>A Study in Scarlet</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book><planner>Daily Planner<kind>day</kind><pages>365</pages></planner><book>
                <name>The Sign of Four</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book><pen><kind>marker</kind><color>blue</color></pen>
<name>A Study in Scarlet</name><name>Arthur Conan Doyle</name><name>The Sign of Four</name><name>Arthur Conan Doyle</name>
<book>
                <name>A Study in Scarlet</name>
                <author><name>Arthur Conan Doyle</name></author>
            </book>

## Related links
- [XML data model](/learn/by-example/xml-data-model/)
- [XML operations](/learn/by-example/xml-operations/)
- [XML access](/learn/by-example/xml-access/)


# XML templates and query

XML templates can be combined with queries. It is possible to have a template containing a query expression, which also contains a template.


```ballerina
import ballerina/io;

type Person record {|
    string name;
    string country;
|};

function personsToXml(Person[] persons) returns xml {
    // Uses a template containing a query expression, which also contains a template.
    return xml`<data>${from var {name, country} in persons
           select xml`<person country="${country}">${name}</person>`}</data>`;
}

public function main() {
    Person[] persons = [
        {name: "Jane", country: "USA"},
        {name: "Mike", country: "Germany"}
    ];
    io:println(personsToXml(persons));
}
```


Output:
$ bal run xml_templates_and_query.bal
<data><person country="USA">Jane</person><person country="Germany">Mike</person></data>

## Related links
- [XML data model](/learn/by-example/xml-data-model/)
- [Query expressions](/learn/by-example/query-expressions/)
- [Iterating over xml with query](/learn/by-example/iterating-over-xml-with-query/)


# XML namespaces

The goal is to support namespaces without adding complexity if you don’t use them. The  `ns:x` qualified name in XML is expanded into `{url}x` where `url` is the namespace name bound to `ns`. 

The XML namespace declarations are kept as attributes using the standard binding of [xmlns](http://www.w3.org/2000/xmlns/).


```ballerina
import ballerina/io;

public function main() {
    // The `p:e` qualified name, where `http://example.com/` is the namespace name bound to `p`,
    // is expanded into `{http://example.com/}e`.
    xml:Element e = xml `<p:e xmlns:p="http://example.com/"/>`;
    string name = e.getName();
    io:println(name);
}
```


Output:
$ bal run xml_namespaces.bal
{http://example.com/}e

## Related links
- [XML data model](/learn/by-example/xml-data-model/)


# XMLNS declarations

The `xmlns` declarations are like import declarations, but bind the prefix to a namespace URL rather than a module. The `xmlns` declarations in the Ballerina module provide namespace context for parsing `xml` templates. 

The Qualified names in Ballerina modules are expanded into `strings` using the `xmlns` declarations in the module. The `xmlns` declarations are also allowed at block level.


```ballerina
import ballerina/io;

// The identifier followed by the `as` keyword is the prefix bound to the namespace name.
// Here `eg` is bound to `"http://example.com"`.
xmlns "http://example.com" as eg;

public function main() {
    // The prefixes to which namespaces declarations are bound to can be used in XML templates.
    xml x = xml `<eg:doc>Hello</eg:doc>`;

    // `xmlns` declarations are also allowed at block level.
    // The `ex` prefix is also bound to `"http://example.com"`.
    xmlns "http://example.com" as ex;

    // The prefixes can also be used in XML navigation. 
    boolean b = x === x.<ex:doc>;

    // Since both `eg` and `ex` bind to the same namespace URL, the following evaluates to `true`.
    io:println(b);

    // An XML qualified name `ex:doc` evaluates to the string `{http://example.com}doc` where 
    // `http://example.com` is the namespace URL bound to `ex`.
    string exdoc = ex:doc;
    io:println(exdoc);
}
```


Output:
$ bal run xmlns_declarations.bal
true
{http://example.com}doc

## Related links
- [XML data model](/learn/by-example/xml-data-model/)
- [XML namespaces](/learn/by-example/xml-namespaces/)


# XML to Record conversion

The `data.xmldata` library provides multiple APIs to perform the conversion from XML source, which can be provided as a `string`, `byte array`, `byte block stream`, or `xml`, into a Ballerina record.

For more information on the underlying module, see the [`data.xmldata` module](https://lib.ballerina.io/ballerina/data.xmldata/latest/).


```ballerina
import ballerina/data.xmldata;
import ballerina/io;

type Book record {
    int id;
    string title;
    string author;
};

xml xmlData = xml `
<book>
    <id>10024</id>
    <title>Clean Code</title>
    <author>Robert C. Martin</author>
</book>`;

string xmlStr = string `
<book>
    <id>10024</id>
    <title>Clean Code</title>
    <author>Robert C. Martin</author>
</book>`;

public function main() returns error? {
    // Convert the XML value to a record type.
    Book book1 = check xmldata:parseAsType(xmlData);
    io:println(book1);

    // Convert the XML string to a record type.
    Book book2 = check xmldata:parseString(xmlStr);
    io:println(book2);

    byte[] xmlByteArr = xmlStr.toBytes();
    // Convert the XML byte array to a record type.
    Book book3 = check xmldata:parseBytes(xmlByteArr);
    io:println(book3);

    stream<byte[], error?> byteBlockStream = new (new ByteBlockGenerator(xmlStr));
    // Convert the XML byte block stream to a record type.
    Book book4 = check xmldata:parseStream(byteBlockStream);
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
$ bal run xml_to_record.bal
{"id":10024,"title":"Clean Code","author":"Robert C. Martin"}
{"id":10024,"title":"Clean Code","author":"Robert C. Martin"}
{"id":10024,"title":"Clean Code","author":"Robert C. Martin"}
{"id":10024,"title":"Clean Code","author":"Robert C. Martin"}


# XML to record conversion with projection

The `data.xmldata` library provides multiple APIs to selectively convert elements and attributes from a XML source, which can be provided as a `string`, `byte array`, `byte block stream`, or `xml`, into a Ballerina record.

For more information on the underlying module, see the [`data.xmldata` module](https://lib.ballerina.io/ballerina/data.xmldata/latest/).


```ballerina
import ballerina/data.xmldata;
import ballerina/io;

// Define a closed record type to capture the required elements and attributes from the XML data.
type Book record {|
    string name;
    string author;
|};

xml xmlData = xml `
<book>
    <name>Clean Code</name>
    <author>Robert C. Martin</author>
    <year>2008</year>
    <publisher>Prentice Hall</publisher>
</book>`;

string xmlStr = string `
<book>
    <name>Clean Code</name>
    <author>Robert C. Martin</author>
    <year>2008</year>
    <publisher>Prentice Hall</publisher>
</book>`;

public function main() returns error? {
    // Based on the expected type, it selectively converts the XML data to the record type.
    Book book = check xmldata:parseAsType(xmlData);
    io:println(book);

    // Based on the expected type, it selectively converts the XML string to the record type.
    Book book2 = check xmldata:parseString(xmlStr);
    io:println(book2);
}
```


Output:
$ bal run xml_to_record_with_projection.bal
{"name":"Clean Code","author":"Robert C. Martin"}
{"name":"Clean Code","author":"Robert C. Martin"}

