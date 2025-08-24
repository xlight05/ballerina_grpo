# Consume services: client objects

Ballerina has a language construct called client objects.  They are a special kind of objects that contain `remote` methods in addition to regular methods.  `remote` methods are used to interact with a remote service. 

Applications typically do not need to write client classes, which are either provided by library modules or generated from some flavor of IDL.


```ballerina
import ballerina/http;
import ballerina/io;

public function main() returns error? {
    // A client object is created by applying `new` to a client class.
    http:Client httpClient = check new ("https://api.github.com");

    // The remote method calls use the `->` syntax. This enables the sequence diagram view.
    http:Response resp = check httpClient->get("/orgs/ballerina-platform/repos");

    io:println(resp.statusCode);
}
```


Output:
$ bal run consuming_services.bal
200


# Provide services

Providing services involves the interaction of three main things. 

1. Service objects are the counterpart of client objects. Service objects also have remote methods and they are remotely accessible to clients. Remote method of a client object typically calls the remote method of a service object.

2. Listener is the entity that receives the network input and then it makes calls to remote methods of attached service objects. Listeners are registered with the module as illustrated in the following example.

3. Modules have a lifecycle and they are initialized on program startup. Modules start up the registered listeners after the initialization and shut them down during the program shutdown.


```ballerina
import ballerina/http;

// Listener declarations are allowed at the module level. 
// They are similar to variable declarations, but register the newly created Listener object with the module.
// If `new` returns an error, then module initialization fails.
listener http:Listener h = new (8080);
```


Output:
$ bal run providing_services.bal


# Module lifecycle

All modules are initialized at program startup. Module initialization is ordered so that if module A imports module B, then module A is initialized after module B. The initialization phase ends by calling the `main` function if there is one.

A module's listeners are registered during module initialization. If there are registered listeners, then the initialization phase is followed by the listening phase.

The listening phase starts by calling the `start` method on each registered listener. The listening phase is terminated by signal (e.g. `SIGINT`, `SIGTERM`).


```ballerina
import ballerina/io;

// Usually, it is an error to import a module without using it but if you want to import a module because of what its initialization does,
// then, use `as _` as done in this example.
import ballerina/grpc as _;

// A module can have an `init` function just like an object.
// The initialization of a module ends by calling its `init` function if there is one.
function init() {
    io:println("Hello world");
}
```


Output:
$ bal run module_lifecycle.bal
Hello world


# Service declaration

A service represents a collection of remotely accessible methods attached to a particular listener. A service declaration is syntactic sugar for creating services in Ballerina.  A service declaration gets desugared into several things including creating a listener object, registering it with the module, creating a service object, attaching the service object to the listener object, etc,.

The type of the listener determines required type of remote methods.


```ballerina
import ballerina/io;
import ballerina/udp;

// You can combine a listener declaration with a service declaration as shown in this example.
service on new udp:Listener(8080) {
    remote function onDatagram(readonly & udp:Datagram dg) {
        io:println("bytes received: ", dg.data.length());
    }
}
```

Run the service using the `bal run` command.


Output:
$ bal run service_declaration.bal
bytes received: 17

Use the following Netcat (or nc) command to send packets to the service.


Output:
$ nc -u localhost 8080
Hello, Ballerina


# Resource methods

- Service objects use `remote` methods to expose services in procedural style: remote methods are named by verbs.
- Service objects use `resource` methods to expose services in an RESTful style: resources are named by nouns. 

Resources are motivated by HTTP, but are general enough also to work for GraphQL. `resource` methods are a network-oriented generalization of OO getter/setter concept.


```ballerina
import ballerina/http;

// Service declaration specifies base path for the resource names. The base path is `/` in this example.
service / on new http:Listener(8080) {
    // Resource method is associated with combination of accessor (`get`) and resource name (`hello`). 
    // Accessors are determined by the network protocol.
    // In HTTP resources, function parameters come from query parameters.
    resource function get hello(string name) returns string {
        return "Hello, " + name;
    }
}
```

Run the service using the `bal run` command.


Output:
$ bal run resource_methods.bal

Run this cURL command to invoke the resource.


Output:
$ curl "localhost:8080/hello?name=Ballerina"
Hello, Ballerina


# Hierarchical resources

Resource name is relative path, which can have multiple path segments. Base path is absolute path. A listener can have multiple services each with different base paths.


```ballerina
import ballerina/http;

// Base path of this service is `/demo`.
service /demo on new http:Listener(8080) {
    // You can combine the base path and the relative path to get the path of the resource (i.e., `/demo/greeting/hello`).
    resource function get greeting/hello(string name) returns string {
        return "Hello, " + name;
    }
}
```

Run the service using the `bal run` command.


Output:
$ bal run hierarchical_resources.bal

Run this cURL command to invoke the resource.


Output:
$ curl "localhost:8080/demo/greeting/hello?name=Ballerina"
Hello, Ballerina


# Resource path parameters

Path segments can be treated as parameters in Ballerina.


```ballerina
import ballerina/http;

service /demo on new http:Listener(8080) {
    // Here is how you can make path segments as parameters.
    resource function get greeting/hello/[string name]() returns string {
        return "Hello, " + name;
    }
}
```

Run the service using the `bal run` command.


Output:
$ bal run resource_path_parameters.bal

Run this cURL command to invoke the resource.


Output:
$ curl "localhost:8080/demo/greeting/hello/Ballerina"
Hello, Ballerina

