import ballerina/http;
import ballerina/io;
import ballerina/lang.value;
import ballerina/file;

// configurable string codeGeneratorUrl = "http://localhost:11434";
configurable string codeServerUrl = "http://localhost:8080";

type CodeServerRequest record {|
    ProjectSource projectSource;
|};
// public type GeneratedData record {|
//     string prompt;
//     string answer;
//     string testCode;
// |};

// json js = check io:fileReadJson("../build_test_dataset.json");
// GeneratedData[] data = check js.cloneWithType();
// final http:Client codeGenerator = check new (codeGeneratorUrl, timeout = 240);
final http:Client codeServer = check new (codeServerUrl, timeout = 240);

public function main() returns error? {
    json testDataset = check io:fileReadJson("../build_test_dataset.json");
    TestCase[] testCases = check value:fromJsonStringWithType(testDataset.toJsonString());
    
    // Initialize i based on the number of directories in failed_projects
    string failedProjectsPath = "../datasets/failed_projects";
    if !check file:test("../datasets/failed_projects", file:EXISTS) {
        check file:createDir("../datasets/failed_projects");
    } 
    file:MetaData[] dirs = check file:readDir(failedProjectsPath);
    int maxProjectNumber = 0;

    foreach file:MetaData dir in dirs {
        if dir.dir {
            string dirName = check file:basename(dir.absPath);
            if dirName.startsWith("project") {
                string numberPart = dirName.substring(7); // Remove "project" prefix
                int|error projectNum = int:fromString(numberPart);
                if projectNum is int && projectNum > maxProjectNumber {
                    maxProjectNumber = projectNum;
                }
            }
        }
    }

    int i = maxProjectNumber + 1;
    
    foreach TestCase testCase in testCases {
        // Check if the prompt already exists in either verified_data.json or error_data.json
        boolean existsInVerified = check promptExistsInJsonFile("verified_data.json", testCase.prompt);
        boolean existsInError = check promptExistsInJsonFile("error_data.json", testCase.prompt);
        
        // Skip processing if prompt exists in either file
        if existsInVerified || existsInError {
            io:println("Skipping prompt as it already exists: ", testCase.prompt);
            io:println("-------------------");
            continue;
        }
        
        string generatedCode = extractCodeBlock(testCase.answer);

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
        io:println("Test Results - Total: ", response.tests.total, 
            ", Passed: ", response.tests.passed, 
            ", Failed: ", response.tests.failed);
        io:println("-------------------");

        if response.diagnostics.length() > 0 || response.tests.failed > 0 {
            io:println("Code generation or testing failed for prompt: ", testCase.prompt);
            check addToJsonArray("error_data.json", testCase);

            string dirName = "project" + i.toString();
            string targetProjectPath = "../datasets/failed_projects/" + dirName;
            //copy file
            check file:copy("../sample_testcase_project", targetProjectPath);
            // add data to file
            check io:fileWriteString(targetProjectPath + "/main.bal", extractCodeBlock(testCase.answer), io:OVERWRITE);
            check io:fileWriteString(targetProjectPath + "/tests/test.bal", testCase.testCode, io:OVERWRITE);
            check io:fileWriteJson(targetProjectPath + "/meta.json", testCase.toJson());
            i += 1;
            //TODO impl move fixed to faield projects to verified
        } else {
            io:println("Code generation and testing succeeded for prompt: ", testCase.prompt);
            check addToJsonArray("verified_data.json", testCase);
        }
    }
}


function addToJsonArray(string jsonFileName, TestCase testCase) returns error? {
        json verifiedData = [];
        string verifiedFilePath = "../datasets/" + jsonFileName;
        
        if check file:test(verifiedFilePath, file:EXISTS) {
            verifiedData = check io:fileReadJson(verifiedFilePath);
        }

        // Convert to array if it's not already
        json[] verifiedArray = verifiedData is json[] ? verifiedData : [];

        // Check if prompt already exists
        boolean promptExists = false;
        foreach json item in verifiedArray {
            if item is map<json> && item["prompt"] == testCase.prompt {
                promptExists = true;
                break;
            }
        }

        // Add to array if prompt doesn't exist
        if !promptExists {
            json newEntry = {
                "prompt": testCase.prompt,
                "answer": testCase.answer,
                "testCode": testCase.testCode
            };
            verifiedArray.push(newEntry);
            
            // Write back to file
            check io:fileWriteJson(verifiedFilePath, verifiedArray);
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

function promptExistsInJsonFile(string jsonFileName, string prompt) returns boolean|error {
    string filePath = "../datasets/" + jsonFileName;
    
    // If file doesn't exist, assume the prompt isn't there
    if !check file:test(filePath, file:EXISTS) {
        return false;
    }
    
    json data = check io:fileReadJson(filePath);
    
    // Convert to array if it's not already
    json[] dataArray = data is json[] ? data : [];
    
    // Check if prompt already exists
    foreach json item in dataArray {
        if item is map<json> && item["prompt"] == prompt {
            return true;
        }
    }
    
    return false;
}
