# Object

The `object` is a basic data type in Ballerina. An object value has named methods and fields and these methods and fields share the same symbol space. This means that it is not possible for an object to have both a field and a method with the same name.

A `class` is used to define an object type and provides a way to construct an object. The `new` expression is used to create an object from a `class` definition.


```ballerina
import ballerina/io;

class Engineer {
    string name;

    function init(string name) {
        self.name = name;
    }

    function getName() returns string {
        return self.name;
    }
}

public function main() {
    // Apply the `new` operator with a `class` to get an `object` value.
    Engineer engineer = new Engineer("Alice");

    // Call the `getName` method using the `obj.method(args)` syntax.
    string engineerName = engineer.getName();
    io:println(engineerName);

    // Accessing the `name`  field using the `obj.field` syntax.
    engineerName = engineer.name;
    io:println(engineerName);
}
```


Output:
$ bal run object.bal
Alice
Alice

## Related links
- [Defining classes](/learn/by-example/defining-classes/)
- [Object constructor](/learn/by-example/object-constructor/)
- [Object value from class definition](/learn/by-example/object-value-from-class-definition/)
- [Visibility of object fields and methods](/learn/by-example/visibility-of-object-fields-and-methods/)
- [Object types](/learn/by-example/object-types/)
- [Object closure](/learn/by-example/object-closure/)


# Defining classes

Classes provide a template for bundling data and functionality together. In Ballerina, classes are defined at the module level. The `init` method is used to initialize an object and any arguments passed to the `new` expression are passed as arguments to the `init` method. The `init` method can also be used to initialize the `final` fields.

The `self` variable is bound to the object and can be used to access the fields and methods of the object.


```ballerina
import ballerina/io;

class Engineer {
    // A `final` field must be assigned exactly once.
    final string name;

    int age;

    // The `init` method initializes the object.
    function init(string name, int age) {
        // The `init` method can initialize the `final` field.
        self.name = name;
        self.age = age;
    }

    function getName() returns string {
        // Methods use `self` to access their fields.
        return self.name;
    }

    function getAge() returns int {
        return self.age;
    }
}

public function main() {
    // Arguments to `new` are passed as arguments to `init`.
    Engineer engineer = new Engineer("Alice", 52);

    io:println(engineer.getName());
    io:println(engineer.getAge());
}
```


Output:
$ bal run defining_classes.bal
Alice
52

## Related links
- [Object](/learn/by-example/object/)
- [Init return type](/learn/by-example/init-return-type/)
- [Object value from class definition](/learn/by-example/object-value-from-class-definition/)


# Object constructor

In Ballerina, there are two ways to construct an object value with named methods and fields: using an object constructor or using the `new` expression with a `class` definition. The `init` method in an object constructor cannot have parameters.


```ballerina
import ballerina/io;

public function main() {
    // Create an object value using the object constructor.
    var engineer = object {
        string name;

        // The `init` function in the object constructor can not have parameters.
        function init() {
            self.name = "";
        }

        function setName(string name) {
            self.name = name;
        }

        function getName() returns string {
            return self.name;
        }
    };

    engineer.setName("Alice");
    io:println(engineer.getName());
}
```


Output:
$ bal run object_constructor.bal
Alice

## Related links
- [Object value from class definition](/learn/by-example/object-value-from-class-definition/)
- [Object types](/learn/by-example/object-types/)


# Object value from class definition

A `class` defines an object type and provides a way to construct an object value.  An object can be constructed from the `class` definition using the implicit and explicit `new` expression. The type of the constructor should be mentioned after `new` for the explicit new expression. For the implicit new expression, the type will be inferred from the expected type.


```ballerina
import ballerina/io;

class Engineer {
    string name;

    function init(string name = "Null") {
        self.name = name;
    }

    function getName() returns string {
        return self.name;
    }
}

public function main() {
    // Explicit new expression.
    // Object is initialized using the default value in the `init` method.
    Engineer engineer1 = new Engineer();
    io:println(engineer1.getName());

    // Object is initialized by passing an argument to the class descriptor with the new expression.
    Engineer engineer2 = new Engineer("Alice");
    io:println(engineer2.getName());

    // Object is initialized by passing a named argument to 
    // the class descriptor with the new expression.
    Engineer engineer3 = new Engineer(name = "Bob");
    io:println(engineer3.getName());

    // Implicit new expression.
    // Object is initialized using the default value in the `init` method.
    Engineer engineer4 = new;
    io:println(engineer4.getName());

    // Object is initialized by passing an argument to the new expression.
    Engineer engineer5 = new ("Alice");
    io:println(engineer5.getName());

    // Object is initialized by passing a named argument to the new expression.
    Engineer engineer6 = new (name = "Bob");
    io:println(engineer6.getName());
}
```


Output:
$ bal run object_value_from_class_definition.bal
Null
Alice
Bob
Null
Alice
Bob

## Related links
- [Object constructor](/learn/by-example/object-constructor/)
- [Defining classes](/learn/by-example/defining-classes/)


# Visibility of object fields and methods

The visibility of each field and method of an object in Ballerina can be set to `private`, `public`, or default (without a visibility qualifier).

- If the visibility is set to `private`, the field or method is only accessible within the `class` definition.
- If the visibility is set to `public`, the field or method is accessible outside the module as well.
- If the visibility is set to default (no visibility qualifier), the field or method is only accessible within the module.

Attempting to access a private field or method from outside the class definition will result in a compile-time error.


```ballerina
import ballerina/io;

class Engineer {
    // The `public` field is accessible outside the module as well.
    public string name;

    // The `private` field is only accessible within the class.
    private decimal salary;

    // The `init` method initializes the object.
    function init(string name) {
        self.name = name;
        self.salary = 0;
    }

    // The default method is only accessible within the module.
    function getName() returns string {
        return self.name;
    }

    // The `private` method is only accessible within the class definition.
    private function addBonus(decimal salary) returns decimal {
        return salary + 100;
    }

    // The `public` method is accessible outside the module as well.
    public function getSalary() returns decimal {
        return self.addBonus(self.salary);
    }

    public function setSalary(decimal salary) {
        self.salary = salary;
    }
}

public function main() {
    // Arguments to `new` are passed as arguments to `init`.
    Engineer engineer = new Engineer("Alice");
    engineer.setSalary(1000);

    io:println(engineer.name);
    io:println(engineer.getName());
    io:println(engineer.getSalary());
}
```


Output:
$ bal run visibility_of_object_fields_and_methods.bal
Alice
Alice
1100

## Related links
- [Object](/learn/by-example/object/)
- [Defining classes](/learn/by-example/defining-classes/)
- [Object value from class definition](/learn/by-example/object-value-from-class-definition/)


# Init return type

`init` function has a return type, which must be a subtype of `error?`. If `init` returns `()`, then, `new` returns the newly constructed `object`. If `init` returns an `error`, then `new` returns that `error`. If `init` does not specify a return type, then the return type defaults to `()` as usual, meaning that `new` will never return an `error`.


```ballerina
import ballerina/io;

// Defines a `class` called `File`.
class File {

    string path;
    string contents;
    // The `init()` method is used to initialize the `object` when creating a new `object`.
    function init(string p, string? c) returns error? {
        self.path = p;
        self.contents = check c.ensureType(string);
        return;
    }

}

public function main() returns error? {
    // `new` returns the newly-constructed `File` object.
    File f = check new File("test.txt", "Hello World");

    io:println(f.contents);
    return;
}
```


Output:
$ bal run init_return_type.bal
Hello World


# Object types

An object type is a type definition without any implementation. It is similar to an interface as defined in the Java programming language. Object typing is structural and an object type looks like a pattern that the object must match.


```ballerina
import ballerina/io;

// The `Hashable` object type with a method called `hash()`, which returns an integer.
type Hashable object {
    function hash() returns int;
};

function h() returns any {
    var obj = object {
        // Implements the `hash()` method defined in the `Hashable` object type.
        function hash() returns int {
            return 42;
        }

        // The object can have other methods.
        function zero() returns int {
            return 0;
        }
    };
    return obj;
}

public function main() {
    // The returned object matches the pattern of the `Hashable` object type,
    // which contains a `hash()` method returning an integer.
    io:println(h() is Hashable);
}
```


Output:
$ bal run object_types.bal
true


# Object type inclusion

Object type inclusion enables two things. Firstly, it allows the creation of an object type that includes another object type such that one interface extends another interface. Secondly, it allows creating a class that includes a type like the class implementing the interface. You can include object types using the `*T` syntax.

The implementation of the object type within the class that includes the type is checked at the compile time.


```ballerina
import ballerina/io;

type Cloneable object {
    function clone() returns Cloneable;
};

type Person object {
    // The `Cloneable` object type is included as a part of the interface of
    // the `Person` object type.
    *Cloneable;

    string name;

    // `getName()` is a part of the `Person`'s own type.
    // The `clone()` function is also included from the `Cloneable` type.
    function getName() returns string;
};

class Engineer {
    // The `Engineer` class includes the `Person` object type.
    // Therefore, it has to implement both the `clone()` and `getName()` methods.
    *Person;

    function init(string name) {
        // The `name` field is included from the `Person` type.
        self.name = name;
    }

    // Returning `Engineer` is valid as the `Engineer` type becomes a subtype of the `Cloneable` type
    // once it includes the `Cloneable` object type.
    function clone() returns Engineer {
        return new (self.name);
    }

    function getName() returns string {
        return self.name;
    }
}

public function main() {
    Engineer engineer = new Engineer("Alice");
    io:println(engineer.getName());

    Engineer engineerClone = engineer.clone();
    io:println(engineerClone.getName());

    io:println(engineer === engineerClone);
}
```


Output:
$ bal run object_type_inclusion.bal
Alice
Alice
false

## Related links
- [Object types](/learn/by-example/object-types/)
- [Defining classes](/learn/by-example/defining-classes/)
- [Type inclusion for records](/learn/by-example/type-inclusion-for-records/)


# Distinct object types

For more explicit control over object type relations you can use `distinct` object types. Each distinct object type declaration has a unique type ID. When you include a distinct object type within another object type declaration, the new type's type ID set will include the type IDs of the included type. When checking if a given object type `OSub` is a subtype of a distinct object type `OSuper` there is the additional requirement that the `OSub` type must contain all the type IDs of the `OSuper` type.

This way you can achieve the same behavior as a nominal type system within Ballerina's structured type system, which is useful to support features such as GraphQL API interfaces.


```ballerina
import ballerina/io;

class Person {
    public string name;

    function init(string name) {
        self.name = name;
    }
};

// The `DistinctPerson` type is a proper subtype of the `Person` type.
distinct class DistinctPerson {
    public string name;

    function init(string name) {
        self.name = name;
    }
}

// The `SomeWhatDistinctPerson` type is a subtype of the `DistinctPerson` type
// since it includes the `DistinctPerson` type's type IDs via inclusion.
class SomeWhatDistinctPerson {
    *DistinctPerson;

    public string name;

    function init(string name) {
        self.name = name;
    }
}

// The `EvenMoreDistinctPerson` type is a proper subtype of the `DistinctPerson` 
// type since it has an additional type ID.
distinct class EvenMoreDistinctPerson {
    *DistinctPerson;

    public string name;

    function init(string name) {
        self.name = name;
    }
}

public function main() {
    Person person = new ("John Smith");
    io:println(person is DistinctPerson);

    DistinctPerson distinctPerson = new ("Alice Johnson");
    io:println(distinctPerson is Person);

    SomeWhatDistinctPerson someWhatDistinctPerson = new ("Michael Brown");
    io:println(someWhatDistinctPerson is DistinctPerson);
    io:println(distinctPerson is SomeWhatDistinctPerson);

    EvenMoreDistinctPerson evenMoreDistinctPerson = new ("Sarah Wilson");
    io:println(evenMoreDistinctPerson is DistinctPerson);
    io:println(distinctPerson is EvenMoreDistinctPerson);
}
```


Output:
$ bal distinct_object_types.bal
false
true
true
true
true
false

## Related links
- [Object types](/learn/by-example/object-types/)
- [Error subtyping](/learn/by-example/error-subtyping/)
- [Defining classes](/learn/by-example/defining-classes/)
- [Flexibly typed](https://ballerina.io/why-ballerina/flexibly-typed/)
- [GraphQL service - Interfaces](https://ballerina.io/learn/by-example/graphql-interfaces/)


# Object closure

The object constructor and function can work as a closure, which can access variables outside of its own scope.


```ballerina
import ballerina/io;

public function main() {
    string[] names = ["Ana", "Alice", "Bob"];

    // Create an object value using an object constructor.
    var engineer = object {
        string name = "";

        function setName(string name) {
            // Access the `names` variable as a closure within the `setName` method in the object constructor.
            names.push(name);
            self.name = name;
        }
    };

    engineer.setName("Walter");
    io:println(engineer.name);
    io:println(names);
}
```


Output:
$ bal run object_closure.bal
Walter
["Ana","Alice","Bob","Walter"]

## Related links

- [Function closure](/learn/by-example/function-closure/)
- [Object constructor](/learn/by-example/object-constructor/)


# Client class

The `client` keyword is used with class definition to define a client class. Ballerina supports defining client objects to allow a program to interact with remote network services. They are a special kind of object that contain `remote` and `resource` methods in addition to regular methods.

Similarly, class objects can be constructed using an object constructor as well.

## Prerequisites
- Run the HTTP service given in the [Basic REST service](/learn/by-example/http-basic-rest-service/) example.


```ballerina
import ballerina/http;
import ballerina/io;

public type Album readonly & record {|
    string title;
    string artist;
|};

public client class Client {
    // The HTTP client to access the HTTP services.
    private final http:Client httpClient;

    function init(string url) returns error? {
        self.httpClient = check new (url);
    }

    resource function get [string path]() returns Album[]|error {
        return check self.httpClient->/[path];
    }

    resource function post [string path](Album album) returns error? {
        Album updatedAlbum = check self.httpClient->/[path].post(album);
        io:println("\nPOST request: ", updatedAlbum);
    }
}

public function main() returns error? {
    Client albumClient = check new ("localhost:9090");

    // `->` is used to access the resource/remote methods in the client class.
    // Sends a `GET` request to the `/albums` resource.
    Album[] albums = check albumClient->/["albums"];
    io:println(albums);

    Album newAlbum = {"title": "Sarah Vaughan and Clifford Brown", "artist": "Sarah Vaughan"};

    // Sends a `POST` request to the `/albums` resource.
    check albumClient->/["albums"].post(newAlbum);
}
```

Run the client program by executing the following command.


Output:
$ bal run client_class.bal
[{"title":"Blue Train","artist":"John Coltrane"},{"title":"Jeru","artist":"Gerry Mulligan"}]

POST request: {"title":"Sarah Vaughan and Clifford Brown","artist":"Sarah Vaughan"}

## Related links
- [Resource methods](/learn/by-example/resource-methods/)
- [Defining classes](/learn/by-example/defining-classes/)
- [Object types](/learn/by-example/object-types/)


# Start service from service class definition

The `service` keyword is used with the class definition to define a service class. A service object can be constructed from a service class. A service object supports network interaction with a remote system that is originated by the remote system. They are a special kind of object that contain `remote` and `resource` methods in addition to regular methods.

The `Listener` object receives network input and makes calls to remote methods of attached service objects. 
The example below demonstrates how to start the service from its class definition.


```ballerina
import ballerina/http;
import ballerina/lang.runtime;

public type Album readonly & record {|
    string title;
    string artist;
|};

// The listener object is attached to the `albumService`.
// It receives inputs from the specified port 9090 and invokes the remote methods.
http:Listener httpListener = check new (9090);

public service class Service {
    *http:Service;

    table<Album> key(title) albums = table [
            {title: "Blue Train", artist: "John Coltrane"},
            {title: "Jeru", artist: "Gerry Mulligan"}
        ];

    resource function get albums() returns Album[] {
        return self.albums.toArray();
    }

    resource function post albums(Album album) {
        self.albums.add(album);
    }
}

public function main() returns error? {
    // Create an HTTP service.
    http:Service albumService = new Service();
    // Attach the service to the listener along with the resource path.
    check httpListener.attach(albumService);
    // Start the listener.
    check httpListener.'start();
    // Register the listener dynamically.
    runtime:registerListener(httpListener);
}
```

Run the service as follows.


Output:
$ bal run start_service_from_service_class_definition.bal

Invoke the service by executing the following cURL command in a new terminal.


Output:
$ curl http://localhost:9090/albums
[{"title":"Blue Train", "artist":"John Coltrane"}, {"title":"Jeru", "artist":"Gerry Mulligan"}]

$ curl http://localhost:9090/albums -H "Content-type:application/json" -d "{\"title\": \"Sarah Vaughan and Clifford Brown\", \"artist\": \"Sarah Vaughan\"}" 
$ curl http://localhost:9090/albums
[{"title":"Blue Train", "artist":"John Coltrane"}, {"title":"Jeru", "artist":"Gerry Mulligan"}, {"title":"Sarah Vaughan and Clifford Brown", "artist":"Sarah Vaughan"}]

## Related links
- [Dynamic listener](/learn/by-example/dynamic-listener/)
- [Object type inclusion](/learn/by-example/object-type-inclusion/)
- [Client class](/learn/by-example/client-class/)

