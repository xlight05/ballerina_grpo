# Configurable variables

A module-level variable can be declared as configurable. The initializer of a configurable variable can be overridden at runtime (e.g., by a TOML file). A variable for which a configuration is required can use an initializer of `?`. The type of a configurable variable must be a subtype of `anydata`.

For more information, see [Configure a sample Ballerina service](/learn/configure-a-sample-ballerina-service/).


```ballerina
// The host of the database server. The default value is `localhost`.
configurable string dbHost = "localhost";

// This specifies that the password must be supplied in a configuration file.
configurable string password = ?;
```


Output:
$ bal run configurable_variables.bal


# Configure via TOML files

The values of the configurable variables can be configured through the configuration files in the TOML(v0.4) format.

The file location can be specified through an environment variable with the name `BAL_CONFIG_FILES`. Specifying multiple configuration files is supported using this environment variable with the OS-specific separator. If an environment variable is not specified, a file named `Config.toml` will be sought in the current working directory.

An environment variable with the name `BAL_CONFIG_DATA` can be used to provide the configuration file content instead of a separate file.

For more information, see [Configure via TOML syntax](/learn/provide-values-to-configurable-variables/#provide-via-toml-syntax/).


```ballerina
import ballerina/io;

type UserInfo record {|
   readonly string username;
   string password;
|};

type UserTable table<UserInfo> key(username);

enum HttpVersion {
   HTTP_1_0 = "1.0",
   HTTP_1_1 = "1.1",
   HTTP_2_0 = "2.0"
}

// The configurable variables of `float`, `string[]`, enum, `record`, and `table` types are initialized.
configurable float maxPayload = 1.0;
configurable string[] acceptTypes = ["text/plain"];
configurable HttpVersion httpVersion = HTTP_1_0;
configurable UserInfo & readonly admin = ?;
configurable UserTable & readonly users = ?;

public function main() {
   io:println("maximum payload (in MB): ", maxPayload);
   io:println("accepted content types: ", acceptTypes);
   io:println("HTTP version: ", httpVersion);
   io:println("admin details: ", admin);
   io:println("users: ", users);
}
```

To run the example, copy the following content to a file named `Config.toml` in the current directory.


```ballerina
maxPayload = 3.21
acceptTypes = ["application/xml", "application/json", "text/plain"]
admin = {username = "admin", password = "password"}
users = [{username = "John", password = "abc123"}, {username = "Bob", password = "cde456"}]
```


Output:
$ bal run configuring_via_toml.bal
maximum payload (in MB): 3.21
accepted content types: ["application/xml","application/json","text/plain"]
HTTP version: 1.0
admin details: {"username":"admin","password":"password"}
users: [{"username":"John","password":"abc123"},{"username":"Bob","password":"cde456"}]


# Configure via command-line arguments

The values of the configurable variables can be configured through the command-line arguments when executing the Ballerina program. The provided value is expected to be the `toString()` representation of the intended value.

The command-line-based configuration is only supported for configurable variables of types `int`, `byte`, `float`, `boolean`, `string`, `decimal`, `enum`, and `xml`.
The `-Ckey=value` syntax can be used to provide values through the command-line parameters.

For more information, see [Configure via command-line arguments](/learn/provide-values-to-configurable-variables/#provide-via-command-line-arguments/).


```ballerina
 import ballerina/io;

enum HttpVersion {
   HTTP_1_0 = "1.0",
   HTTP_1_1 = "1.1",
   HTTP_2_0 = "2.0"
}

// The configurable variables of `float`, `union`, and `enum` types are initialized.
configurable float maxPayload = 1.0;
configurable string|int localId = ?;
configurable HttpVersion httpVersion = HTTP_1_0;

public function main() {
   io:println("maximum payload (in MB): ", maxPayload);
   io:println("local ID: ", localId);
   io:println("HTTP version: ", httpVersion);
}
```


Output:
$ bal run configuring_via_cli.bal -- -CmaxPayload=2.5 -ClocalId=ID-1 -ChttpVersion=2.0
maximum payload (in MB): 2.5
local ID: ID-1
HTTP version: 2.0

