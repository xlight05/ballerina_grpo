import ballerina/io;
// import ballerina/file;
// import ballerina/np;

public type GeneratedData record {
    string prompt;
    string answer;
    string testCode;
};

json js = check io:fileReadJson("../datasets/verified_data_fixed.json");
GeneratedData[] data = check js.cloneWithType();

public function main() returns error? {
    // io:println("Hello, World!");
    foreach int i in 0...data.length()-1 {
        GeneratedData dataBlock = data[i];
        string dirName = "project" + i.toString();
        string targetProjectPath = "../project_dataset/" + dirName;
        //copy file
        // check file:copy("../sample_testcase_project", targetProjectPath);
        // add data to file
        check io:fileWriteString(targetProjectPath + "/main.bal", dataBlock.answer, io:OVERWRITE);
        check io:fileWriteString(targetProjectPath + "/tests/test.bal", dataBlock.testCode, io:OVERWRITE);

    }
    
}
