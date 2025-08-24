import ballerina/lang.regexp;
import ballerina/io;
import ballerina/file;

configurable string examplesPath = "/Users/wso2/repos/ballerina-distribution/examples";

public function main() returns error? {
    // Read index.json
    json indexContent = check io:fileReadJson(string `${examplesPath}/index.json`);
    Category[] categories = check indexContent.cloneWithType();
    
    // Create language_concepts directory if it doesn't exist
    check createLanguageConceptsDir();
    
    foreach Category category in categories {
        if category.category == "Language concepts" {
            boolean? isLearnByExample = category.isLearnByExample;
            if isLearnByExample is boolean{
                if !isLearnByExample {
                    continue;
                }
            }
            string[] mdContents = [];
            foreach Sample sample in category.samples {
                string samplePath = string `${examplesPath}/${sample.url}`;
                
                // Read the markdown file
                string[] mdContent = check io:fileReadLines(check getMdFilePath(samplePath, sample.url));
                
                // Process code blocks
                string processedContent = check processMarkdown(mdContent, samplePath);
                mdContents.push(processedContent);
            }
            
            // Join contents for this category
            string categoryContent = string:'join("\n\n", ...mdContents);
            
            // Create file name from category title
            string fileName = getFileNameFromTitle(category.title);
            
            // Write category content to separate file
            check writeOutputFile(string `./language_concepts/${fileName}`, categoryContent);
        }
    }
}

function processMarkdown(string[] content, string sampleDir) returns string|error {
    string processedContent = "";
    
    foreach string line in content {
        if line.includes("::: code ") {
            string[] parts = re `::: code (.+) :::`.split(line);
            if parts.length() == 2 {
                regexp:Groups? fullMatchGroups = re `::: code (.+) :::`.fullMatchGroups(line);
                if fullMatchGroups is regexp:Groups {
                    string fileName = (check fullMatchGroups[1].ensureType(regexp:Span)).substring().trim();
                    string sourceCode = check io:fileReadString(string `${sampleDir}/${fileName}`);
                    processedContent += string `
${"```"}ballerina
${sourceCode}
${"```"}
`;
                }
            }
        } else if line.includes("::: out ") {
            string[] parts = re `::: out (.+) :::`.split(line);
            if parts.length() == 2 {
                regexp:Groups? fullMatchGroups = re `::: out (.+) :::`.fullMatchGroups(line);
                if fullMatchGroups is regexp:Groups {
                    string fileName = (check fullMatchGroups[1].ensureType(regexp:Span)).substring().trim();
                    string output = check io:fileReadString(string `${sampleDir}/${fileName}`);
                    processedContent += string `
Output:
${output}
`;
                }
            }
        } else {
            processedContent += line + "\n";
        }
    }
    return processedContent;
}

function writeOutputFile(string path, string content) returns error? {
    string[] lines = [content];
    return io:fileWriteLines(path, lines);
}

function getMdFilePath(string sampleDir, string url) returns string|error {
    boolean exists = check file:test(string `${sampleDir}/${url}.md`, file:EXISTS);
    if exists {
        return string `${sampleDir}/${url}.md`;
    } else {
        string newName = string `${re `-`.replaceAll(url, "_")}.md`;
        exists = check file:test(string `${sampleDir}/${newName}`, file:EXISTS);
        if exists {
            return string `${sampleDir}/${newName}`;
        }
        return error("md file not found" + string `${sampleDir}/${url}.md`);
    }
}

function createLanguageConceptsDir() returns error? {
    boolean dirExists = check file:test("./language_concepts", file:EXISTS);
    if !dirExists {
        check file:createDir("./language_concepts");
    }
}

function getFileNameFromTitle(string title) returns string {
    // Convert title to lowercase and replace spaces with underscores
    string fileName = re `[^a-zA-Z0-9]+`.replaceAll(title.toLowerAscii(), "_");
    return string `${fileName}.md`;
}
