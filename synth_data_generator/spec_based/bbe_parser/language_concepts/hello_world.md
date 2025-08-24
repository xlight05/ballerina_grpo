# Hello world main

Let's write the `Hello World` program in Ballerina.


```ballerina
import ballerina/io;

public function main() {
    io:println("Hello, World!");
}
```

To run this sample, place the source code in a file named `hello_world.bal` and use the `bal run` command.


Output:
$ bal run hello_world.bal
Hello, World!


# Hello world service

Let's write a simple HTTP service in Ballerina. This example demonstrates the network primitives in the language that make it simpler to develop services.


```ballerina
import ballerina/http;

service / on new http:Listener(9090) {

    // This function responds with `string` value `Hello, World!` to HTTP GET requests.
    resource function get greeting() returns string {
        return "Hello, World!";
    }
}
```

Run the service as follows.


Output:
$ bal run hello_world_service.bal

Invoke the service by executing the following cURL command in a new terminal.


Output:
$ curl http://localhost:9090/greeting
Hello, World!

