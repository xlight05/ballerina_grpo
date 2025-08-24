import ballerina/io;
// import ballerina/file;

type Data record {|
    string prompt;
    string difficulty;
    string answer;
|};

public function main() returns error? {
    json fileReadJson = check io:fileReadJson("../build_test_dataset.json");
    anydata[] dataset = check fileReadJson.cloneWithType();
    io:println("Full data length: ", dataset.length());

    fileReadJson = check io:fileReadJson("../datasets/verified_data.json");
    dataset = check fileReadJson.cloneWithType();
    io:println("Correct data length: ", dataset.length());


    fileReadJson = check io:fileReadJson("../datasets/verified_data_fixed.json");
    dataset = check fileReadJson.cloneWithType();
    io:println("Correct fixed data length: ", dataset.length());


    fileReadJson = check io:fileReadJson("../datasets/error_data.json");
    dataset = check fileReadJson.cloneWithType();
    io:println("Failed data length: ", dataset.length());

    // check writeToFile();

}


function writeToFile() returns error?{
    json synthData = check io:fileReadJson("../datasets/verified_data_fixed.json");
    json[] synthDataset = check synthData.cloneWithType();

    json bbeData = check io:fileReadJson("../bbe_data.json");
    json[] bbeDataset = check bbeData.cloneWithType();

    json[] combinedDataset = [... bbeDataset, ... synthDataset];
    check io:fileWriteJson("../datasets/combined_dataset.json", combinedDataset.toJson());
}
