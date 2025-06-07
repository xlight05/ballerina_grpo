import ballerina/io;
import ballerina/http;
import ballerina/lang.value;
import ballerina/file;

configurable string codeServerUrl = "http://localhost:8080";

type CodeServerRequest record {|
    ProjectSource projectSource;
|};

// Client to connect to the code server
final http:Client codeServer = check new (codeServerUrl, timeout = 240);

public function main() returns error? {
    // Path to failed projects directory
    string failedProjectsPath = "../datasets/failed_projects";
    
    // Check if failed projects directory exists
    boolean failedProjectsDirExists = check file:test(failedProjectsPath, file:EXISTS);
    if (!failedProjectsDirExists) {
        io:println("Failed projects directory doesn't exist at: " + failedProjectsPath);
        return;
    }
    
    // Get all directories in the failed projects directory
    string[] failedProjects = check getProjectDirectories(failedProjectsPath);
    
    if failedProjects.length() == 0 {
        io:println("No failed projects found in directory: " + failedProjectsPath);
        return;
    }
    
    io:println("Found " + failedProjects.length().toString() + " failed projects to revalidate");
    
    // Load error_data.json and verified_data.json
    json errorData = [];
    json verifiedData = [];
    
    string errorDataPath = "../datasets/error_data.json";
    string verifiedDataPath = "../datasets/verified_data.json";
    
    // Check if error data file exists and load it
    if check file:test(errorDataPath, file:EXISTS) {
        errorData = check io:fileReadJson(errorDataPath);
    }
    
    // Check if verified data file exists and load it
    if check file:test(verifiedDataPath, file:EXISTS) {
        verifiedData = check io:fileReadJson(verifiedDataPath);
    }
    
    // Convert to arrays if they're not already
    json[] errorArray = errorData is json[] ? errorData : [];
    json[] verifiedArray = verifiedData is json[] ? verifiedData : [];
    
    // Revalidate each failed project
    foreach string projectPath in failedProjects {
        io:println("\nRevalidating project: " + projectPath);
        
        // Read main.bal (source file)
        string mainBalPath = projectPath + "/main.bal";
        string mainContent = check io:fileReadString(mainBalPath);
        
        // Read tests/test.bal (test file)
        string testBalPath = projectPath + "/tests/test.bal";
        string testContent = check io:fileReadString(testBalPath);
        
        // Read meta.json
        string metaJsonPath = projectPath + "/meta.json";
        json metaJson = check io:fileReadJson(metaJsonPath);
        TestCase testCase = check value:fromJsonWithType(metaJson, TestCase);
        
        // Prepare code server payload
        ProjectSource payload = {
            sourceFiles: [
                {
                    fileName: "main.bal",
                    content: mainContent
                }
            ],
            testFiles: [
                {
                    fileName: "test.bal",
                    content: testContent
                }
            ]
        };
        
        CodeServerRequest codeServerRequest = {
            projectSource: payload
        };
        
        // Call code server to validate the project
        CodeServerResponse response = check codeServer->/project/code\-server.post(codeServerRequest);
        
        // Print validation results
        io:println("Diagnostics: ", response.diagnostics);
        io:println("Test Results - Total: ", response.tests.total, 
            ", Passed: ", response.tests.passed, 
            ", Failed: ", response.tests.failed);
        
        // Check if project is now valid (no diagnostics and all tests passing)
        if response.diagnostics.length() == 0 && response.tests.failed == 0 {
            io:println("Project is now valid! Moving from error_data.json to verified_data.json");
            
            // Update meta.json if source files were changed
            boolean sourceChanged = checkSourceChanged(mainContent, testContent, testCase);
            if sourceChanged {
                // Update answer and testCode fields in meta.json
                testCase.answer = updateCodeBlock(testCase.answer, mainContent);
                testCase.testCode = testContent;
                
                // Write updated meta.json
                check io:fileWriteJson(metaJsonPath, testCase.toJson());
                io:println("Updated meta.json with current source code");
            }
            
            // Remove from error_data.json
            errorArray = removeFromArray(errorArray, testCase.prompt);
            
            // Add to verified_data.json if not already there
            boolean alreadyVerified = checkExistsInArray(verifiedArray, testCase.prompt);
            if !alreadyVerified {
                verifiedArray.push(testCase.toJson());
            }
            
            // Remove the project folder from failed_projects directory
            check file:remove(projectPath, file:RECURSIVE);
            io:println("Removed project folder: " + projectPath);
        } else {
            io:println("Project is still invalid. Keeping in error_data.json");
        }
    }
    
    // Write updated error_data.json and verified_data.json
    check io:fileWriteJson(errorDataPath, errorArray);
    check io:fileWriteJson(verifiedDataPath, verifiedArray);
    
    io:println("\nRevalidation complete!");
}

// Get all project directories from the failed projects directory
function getProjectDirectories(string basePath) returns string[]|error {
    string[] directories = [];
    (file:MetaData & readonly)[] dirEntries = check file:readDir(basePath);
    
    check from file:MetaData entry in dirEntries
        where entry.dir
        do {
            directories.push(entry.absPath);
        };
    
    return directories;
}

// Check if source files were changed compared to what's in meta.json
function checkSourceChanged(string mainContent, string testContent, TestCase testCase) returns boolean {
    string extractedMainContent = extractCodeBlock(testCase.answer);
    return mainContent != extractedMainContent || testContent != testCase.testCode;
}

// Remove an entry from a JSON array based on the prompt
function removeFromArray(json[] array, string prompt) returns json[] {
    json[] newArray = [];
    
    foreach json item in array {
        if item is map<json> && item["prompt"] != prompt {
            newArray.push(item);
        }
    }
    
    return newArray;
}

// Check if a prompt already exists in a JSON array
function checkExistsInArray(json[] array, string prompt) returns boolean {
    foreach json item in array {
        if item is map<json> && item["prompt"] == prompt {
            return true;
        }
    }
    
    return false;
}

// Extract code block from a response string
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

// Update code block in a response string
function updateCodeBlock(string response, string newCode) returns string {
    int? startIndex = response.indexOf("```ballerina");
    if startIndex is () {
        return response;
    }
    
    int? endIndex = response.indexOf("```", startIndex + 12);
    if endIndex is () {
        return response;
    }
    
    return response.substring(0, startIndex + 12) + newCode + response.substring(endIndex);
}
