import ballerina/http;
import ballerina/io;
import ballerina/lang.value;

configurable string codeGeneratorUrl = "http://localhost:11434";
configurable string codeServerUrl = "http://localhost:8080";

type CodeServerRequest record {|
    ProjectSource projectSource;
|};

final http:Client codeGenerator = check new (codeGeneratorUrl, timeout = 240);
final http:Client codeServer = check new (codeServerUrl, timeout = 240);

public function main() returns error? {
    json testDataset = check io:fileReadJson("test_dataset.json");
    TestCase[] testCases = check value:fromJsonStringWithType(testDataset.toJsonString());

    foreach TestCase testCase in testCases {
        // Call code generator
        json generatePayload = {
            "model": "bal-coder:7b-v1",
            "prompt": testCase.prompt + " using the Ballerina programming language. Return the code inside a code block. ```ballerina",
            "stream": false
        };
        GenerateResponse generateResponse = check codeGenerator->/api/generate.post(generatePayload);

        // Extract code blocks from response
        string generatedCode = extractCodeBlock(generateResponse.response);

        // Prepare code server payload
        ProjectSource payload = {
            sourceFiles: [
                {
                    fileName: "main.bal",
                    content: generatedCode
                }
            ],
            testFiles: [
                {
                    fileName: "test.bal",
                    content: testCase.testCode
                }
            ]
        };

        CodeServerRequest codeServerRequest = {
            projectSource: payload
        };

        // Call code server
        CodeServerResponse response = check codeServer->/project/code\-server.post(codeServerRequest);

        // Print results
        io:println("Prompt: ", testCase.prompt);
        io:println("Diagnostics: ", response.diagnostics);
        io:println("Test Results - Total: ", response.test.total, 
            ", Passed: ", response.test.passed, 
            ", Failed: ", response.test.failed);
        io:println("-------------------");
    }
}

function extractCodeBlock(string response) returns string {
    int? startIndex = response.indexOf("```ballerina");
    if startIndex is () {
        return "";
    }
    
    int? endIndex = response.indexOf("```", startIndex + 12);
    if endIndex is () {
        return "";
    }
    
    return response.substring(startIndex + 12, endIndex);
}
