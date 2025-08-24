import * as fs from 'fs';
import * as path from 'path';

interface ResponseData {
  custom_id: string;
  result: {
    type: string;
    message: {
      id: string;
      type: string;
      role: string;
      model: string;
      content: Array<{
        type: string;
        text: string;
      }>;
      stop_reason: string;
      stop_sequence: null;
      usage: {
        input_tokens: number;
        cache_creation_input_tokens: number;
        cache_read_input_tokens: number;
        cache_creation: {
          ephemeral_5m_input_tokens: number;
          ephemeral_1h_input_tokens: number;
        };
        output_tokens: number;
        service_tier: string;
      };
    };
  };
}

function extractContent(text: string, tag: string): string | null {
  const startTag = `<${tag}>`;
  const endTag = `</${tag}>`;
  
  const startIndex = text.indexOf(startTag);
  if (startIndex === -1) return null;
  
  const contentStart = startIndex + startTag.length;
  const endIndex = text.indexOf(endTag, contentStart);
  if (endIndex === -1) return null;
  
  return text.substring(contentStart, endIndex).trim();
}

function extractBallerinaCodeBlocks(text: string): string | null {
  const ballerinaCodeBlockRegex = /```ballerina\n([\s\S]*?)\n```/g;
  const matches = [];
  let match;
  
  while ((match = ballerinaCodeBlockRegex.exec(text)) !== null) {
    matches.push(match[1]);
  }
  
  return matches.length > 0 ? matches.join('\n\n') : null;
}

function main() {
  try {
    const jsonlPath = path.join(__dirname, '..', 'responses.jsonl');
    const rawData = fs.readFileSync(jsonlPath, 'utf8');
    const lines = rawData.trim().split('\n');
    
    // Create output directory
    const outputDir = path.join(__dirname, '..', 'output');
    if (!fs.existsSync(outputDir)) fs.mkdirSync(outputDir, { recursive: true });
    
    // Array to store JSON data
    const jsonData: Array<{id: string, prompt: string, test: string}> = [];
    
    lines.forEach((line, index) => {
      try {
        const data: ResponseData = JSON.parse(line);
        const textContent = data.result.message.content[0].text;
        const customId = data.custom_id;
        
        // Create individual folder for this request
        const requestDir = path.join(outputDir, customId);
        if (!fs.existsSync(requestDir)) fs.mkdirSync(requestDir, { recursive: true });
        
        // Extract prompt content
        const promptContent = extractContent(textContent, 'prompt');
        let promptText = '';
        if (promptContent) {
          const promptFile = path.join(requestDir, 'prompt.txt');
          fs.writeFileSync(promptFile, promptContent);
          promptText = promptContent;
        }
        
        // Extract tests content and get only Ballerina code blocks
        const testsContent = extractContent(textContent, 'tests');
        let testText = '';
        if (testsContent) {
          const ballerinaCode = extractBallerinaCodeBlocks(testsContent);
          if (ballerinaCode) {
            const testFile = path.join(requestDir, 'test.bal');
            fs.writeFileSync(testFile, ballerinaCode);
            testText = ballerinaCode;
          }
        }
        
        // Add to JSON array
        jsonData.push({
          id: customId,
          prompt: promptText,
          test: testText
        });
        
      } catch (lineError) {
        console.error(`Error processing line ${index + 1}:`, lineError);
      }
    });
    
    // Write JSON file
    const jsonFile = path.join(outputDir, 'dataset.json');
    fs.writeFileSync(jsonFile, JSON.stringify(jsonData, null, 2));
    
    console.log(`Processed ${lines.length} entries`);
    console.log(`Output written to: ${outputDir}`);
    console.log(`JSON dataset written to: ${jsonFile}`);
    
  } catch (error) {
    console.error('Error:', error);
  }
}

main();