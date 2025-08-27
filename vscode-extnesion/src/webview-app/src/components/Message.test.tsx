import React from 'react';
import { render, screen } from '@testing-library/react';
import { Message } from './Message';

// clsx is mocked via moduleNameMapper in jest.config.js

// Mock the CodeBlock component
jest.mock('./CodeBlock', () => ({
  CodeBlock: ({ code, language }: { code: string; language?: string }) => (
    <div data-testid="code-block" data-language={language}>
      {code}
    </div>
  )
}));

// Mock the communication provider since tests don't need actual VSCode communication
jest.mock('../providers/CommunicationProvider', () => ({
  useCommunication: () => ({
    insertCode: jest.fn(),
  }),
}));

// Mock the logging provider
jest.mock('../providers/LoggingProvider', () => ({
  useLogger: () => ({
    debug: jest.fn(),
    error: jest.fn(),
  }),
}));

interface ChatMessage {
  id: string;
  content: string;
  isUser: boolean;
  isError?: boolean;
  timestamp: number;
}

const createMessage = (content: string, isUser: boolean = false): ChatMessage => ({
  id: `test-${Date.now()}`,
  content,
  isUser,
  timestamp: Date.now(),
});

describe('Message Component - XML Tag Filtering', () => {
  describe('XML Tag Removal', () => {
    test('removes standalone opening XML tags', () => {
      const message = createMessage('Here is some code: <CODE> function test() { return true; }');
      render(<Message message={message} />);
      
      const messageText = screen.getByText(/Here is some code:.*function test/);
      expect(messageText.textContent).not.toContain('<CODE>');
    });

    test('removes standalone closing XML tags', () => {
      const message = createMessage('function test() { return true; } </CODE> End of code.');
      render(<Message message={message} />);
      
      const messageText = screen.getByText(/function test.*End of code/);
      expect(messageText.textContent).not.toContain('</CODE>');
    });

    test('removes both opening and closing XML tags', () => {
      const message = createMessage('Start <CODE> function test() { } </CODE> End <TESTS> test code </TESTS> Done');
      render(<Message message={message} />);
      
      const element = screen.getByText(/Start.*function test.*End.*test code.*Done/);
      expect(element.textContent).not.toContain('<CODE>');
      expect(element.textContent).not.toContain('</CODE>');
      expect(element.textContent).not.toContain('<TESTS>');
      expect(element.textContent).not.toContain('</TESTS>');
    });

    test('removes partial XML tags', () => {
      const message = createMessage('Some text <COD and <TES and </CO partial tags');
      render(<Message message={message} />);
      
      const element = screen.getByText(/Some text.*and.*and.*partial tags/);
      expect(element.textContent).not.toContain('<COD');
      expect(element.textContent).not.toContain('<TES');
      expect(element.textContent).not.toContain('</CO');
    });
  });

  describe('XML-Wrapped Code Block Extraction', () => {
    test('extracts code from XML-wrapped code blocks', () => {
      const message = createMessage('Here is code: <CODE>```ballerina\nfunction fibonacci(int n) returns int {\n    return n;\n}\n```</CODE>');
      render(<Message message={message} />);
      
      // Should have extracted the code into a CodeBlock component
      const codeBlock = screen.getByTestId('code-block');
      expect(codeBlock).toBeInTheDocument();
      expect(codeBlock.getAttribute('data-language')).toBe('ballerina');
      expect(codeBlock.textContent).toContain('function fibonacci');
      
      // XML tags should not be visible in the text
      expect(screen.queryByText(/<CODE>/)).not.toBeInTheDocument();
      expect(screen.queryByText(/<\/CODE>/)).not.toBeInTheDocument();
    });

    test('extracts code from TESTS XML blocks', () => {
      const message = createMessage('Tests: <TESTS>```ballerina\n@test:Config\nfunction testFibonacci() {\n}\n```</TESTS>');
      render(<Message message={message} />);
      
      const codeBlock = screen.getByTestId('code-block');
      expect(codeBlock).toBeInTheDocument();
      expect(codeBlock.textContent).toContain('@test:Config');
      expect(codeBlock.textContent).toContain('testFibonacci');
      
      expect(screen.queryByText(/<TESTS>/)).not.toBeInTheDocument();
      expect(screen.queryByText(/<\/TESTS>/)).not.toBeInTheDocument();
    });

    test('handles multiple XML-wrapped code blocks', () => {
      const message = createMessage(`
        Main code: <CODE>\`\`\`ballerina
        function main() {}
        \`\`\`</CODE>
        
        Test code: <TESTS>\`\`\`ballerina
        function test() {}
        \`\`\`</TESTS>
      `);
      render(<Message message={message} />);
      
      const codeBlocks = screen.getAllByTestId('code-block');
      expect(codeBlocks).toHaveLength(2);
      expect(codeBlocks[0].textContent).toContain('function main');
      expect(codeBlocks[1].textContent).toContain('function test');
    });

    test('handles XML blocks without language specification', () => {
      const message = createMessage('<CODE>```\nfunction test() {}\n```</CODE>');
      render(<Message message={message} />);
      
      const codeBlock = screen.getByTestId('code-block');
      expect(codeBlock.getAttribute('data-language')).toBe('ballerina'); // Should default to ballerina
    });
  });

  describe('Streaming Content', () => {
    test('removes incomplete XML tags during streaming', () => {
      const message = createMessage('Here is some code <COD');
      render(<Message message={message} isStreaming={true} />);
      
      const element = screen.getByText(/Here is some code/);
      expect(element.textContent).not.toContain('<COD');
      expect(element.textContent).toBe('Here is some code');
    });

    test('shows partial code blocks during streaming', () => {
      const message = createMessage('Code example:\n```ballerina\nfunction fibonacci(int n) {\n    if n <= 1 {\n        return n;\n    }');
      render(<Message message={message} isStreaming={true} />);
      
      // Should show the partial code block
      const codeBlock = screen.getByTestId('code-block');
      expect(codeBlock).toBeInTheDocument();
      expect(codeBlock.textContent).toContain('function fibonacci');
      expect(codeBlock.textContent).toContain('if n <= 1');
      expect(codeBlock.textContent).toContain('return n');
      
      // Text before code block should still be visible
      expect(screen.getByText('Code example:')).toBeInTheDocument();
    });

    test('shows progressive code block content during streaming', () => {
      const message = createMessage('Here is code:\n```ballerina\nfunction test() {\n    return true;');
      render(<Message message={message} isStreaming={true} />);
      
      const codeBlock = screen.getByTestId('code-block');
      expect(codeBlock.textContent).toContain('function test()');
      expect(codeBlock.textContent).toContain('return true');
    });

    test('hides empty code blocks during streaming', () => {
      const message = createMessage('Starting code: ```ballerina\n');
      render(<Message message={message} isStreaming={true} />);
      
      // Should not show empty code block
      expect(screen.queryByTestId('code-block')).not.toBeInTheDocument();
      expect(screen.getByText('Starting code:')).toBeInTheDocument();
    });

    test('handles XML tags in streaming code blocks', () => {
      const message = createMessage('Code: <CODE>```ballerina\nfunction process<T>(value: T) {\n    return value;');
      render(<Message message={message} isStreaming={true} />);
      
      // Should remove <CODE> XML tag but preserve <T> in code
      expect(screen.queryByText('<CODE>')).not.toBeInTheDocument();
      
      const codeBlock = screen.getByTestId('code-block');
      expect(codeBlock.textContent).toContain('function process<T>');
      expect(codeBlock.textContent).toContain('value: T');
    });

    test('removes incomplete XML-wrapped blocks during streaming', () => {
      const message = createMessage('Code: <CODE>```ballerina\nfunction incomplete');
      render(<Message message={message} isStreaming={true} />);
      
      // Should show the code block content even though XML wrapper is incomplete
      const codeBlock = screen.getByTestId('code-block');
      expect(codeBlock.textContent).toContain('function incomplete');
      
      // XML tags should be removed
      expect(screen.queryByText('<CODE>')).not.toBeInTheDocument();
      expect(screen.getByText('Code:')).toBeInTheDocument();
    });

    test('handles complete XML blocks properly during streaming', () => {
      const message = createMessage('Code: <CODE>```ballerina\nfunction complete() {}\n```</CODE> Done!');
      render(<Message message={message} isStreaming={true} />);
      
      // Should extract the complete code block
      const codeBlock = screen.getByTestId('code-block');
      expect(codeBlock.textContent).toContain('function complete');
      
      // Should show the text before and after, without XML tags
      expect(screen.getByText(/Code:.*Done!/)).toBeInTheDocument();
      expect(screen.queryByText('<CODE>')).not.toBeInTheDocument();
      expect(screen.queryByText('</CODE>')).not.toBeInTheDocument();
    });

    test('handles mixed streaming content with multiple code blocks', () => {
      const message = createMessage(`Implementation:
<CODE>\`\`\`ballerina
function main() {
    fibonacci(10);
}
\`\`\`</CODE>

Test case:
\`\`\`ballerina
function testFib() {
    assert fibonacci(5) == 5;`);
      render(<Message message={message} isStreaming={true} />);
      
      const codeBlocks = screen.getAllByTestId('code-block');
      expect(codeBlocks).toHaveLength(2);
      
      // First code block (complete)
      expect(codeBlocks[0].textContent).toContain('function main');
      expect(codeBlocks[0].textContent).toContain('fibonacci(10)');
      
      // Second code block (streaming/incomplete)
      expect(codeBlocks[1].textContent).toContain('function testFib');
      expect(codeBlocks[1].textContent).toContain('assert fibonacci(5)');
    });

    test('preserves mathematical operators in streaming content', () => {
      const message = createMessage('Formula: result < 10 && value > 5 <COD');
      render(<Message message={message} isStreaming={true} />);
      
      const element = screen.getByText(/Formula:/);
      expect(element.textContent).toContain('result < 10');
      expect(element.textContent).toContain('value > 5');
      expect(element.textContent).not.toContain('<COD');
    });
  });

  describe('Mixed Content', () => {
    test('handles mix of XML tags and regular content', () => {
      const message = createMessage(`
        Here's a function:
        <CODE>\`\`\`ballerina
        function fibonacci(int n) returns int {
            if n <= 1 {
                return n;
            }
            return fibonacci(n-1) + fibonacci(n-2);
        }
        \`\`\`</CODE>
        
        Additional standalone tags: <TESTS> <CODE> </TESTS>
        
        And some regular code:
        \`\`\`ballerina
        function main() {}
        \`\`\`
      `);
      render(<Message message={message} />);
      
      const codeBlocks = screen.getAllByTestId('code-block');
      expect(codeBlocks).toHaveLength(2);
      
      // First code block should be from XML extraction
      expect(codeBlocks[0].textContent).toContain('fibonacci');
      
      // Second code block should be regular markdown
      expect(codeBlocks[1].textContent).toContain('function main');
      
      // Standalone XML tags should be removed
      expect(screen.queryByText('<TESTS>')).not.toBeInTheDocument();
      expect(screen.queryByText('<CODE>')).not.toBeInTheDocument();
      expect(screen.queryByText('</TESTS>')).not.toBeInTheDocument();
    });

    test('preserves regular text content', () => {
      const message = createMessage('This is regular text with no XML tags. It should remain unchanged.');
      render(<Message message={message} />);
      
      expect(screen.getByText('This is regular text with no XML tags. It should remain unchanged.')).toBeInTheDocument();
    });
  });

  describe('Final vs Streaming Behavior', () => {
    test('final rendering matches streaming rendering for complete content', () => {
      const content = 'Code:\n<CODE>```ballerina\nfunction fibonacci(int n) returns int {\n    return n;\n}\n```</CODE>\nEnd of example.';
      
      // Render as final (non-streaming)
      const finalMessage = createMessage(content);
      const { container: finalContainer } = render(<Message message={finalMessage} isStreaming={false} />);
      
      // Render as streaming
      const streamingMessage = createMessage(content);
      const { container: streamingContainer } = render(<Message message={streamingMessage} isStreaming={true} />);
      
      // Both should have code blocks with same content
      const finalCodeBlocks = finalContainer.querySelectorAll('[data-testid="code-block"]');
      const streamingCodeBlocks = streamingContainer.querySelectorAll('[data-testid="code-block"]');
      
      expect(finalCodeBlocks).toHaveLength(1);
      expect(streamingCodeBlocks).toHaveLength(1);
      expect(finalCodeBlocks[0].textContent).toBe(streamingCodeBlocks[0].textContent);
    });

    test('streaming shows partial blocks while final only shows complete blocks', () => {
      const partialContent = 'Code:\n```ballerina\nfunction test() {\n    return true;';
      
      // Final rendering (incomplete block)
      const finalMessage = createMessage(partialContent);
      render(<Message message={finalMessage} isStreaming={false} />);
      expect(screen.queryByTestId('code-block')).not.toBeInTheDocument(); // No incomplete blocks in final
      
      // Streaming rendering (should show partial)
      const streamingMessage = createMessage(partialContent);
      render(<Message message={streamingMessage} isStreaming={true} />);
      expect(screen.getByTestId('code-block')).toBeInTheDocument(); // Shows partial blocks during streaming
    });

    test('both final and streaming remove XML tags consistently', () => {
      const content = 'Start <CODE> middle </CODE> <TESTS> end';
      
      // Final rendering
      const finalMessage = createMessage(content);
      const { container: finalContainer } = render(<Message message={finalMessage} isStreaming={false} />);
      
      // Streaming rendering  
      const streamingMessage = createMessage(content);
      const { container: streamingContainer } = render(<Message message={streamingMessage} isStreaming={true} />);
      
      // Both should remove XML tags
      expect(finalContainer.textContent).not.toContain('<CODE>');
      expect(finalContainer.textContent).not.toContain('</CODE>');
      expect(finalContainer.textContent).not.toContain('<TESTS>');
      
      expect(streamingContainer.textContent).not.toContain('<CODE>');
      expect(streamingContainer.textContent).not.toContain('</CODE>');
      expect(streamingContainer.textContent).not.toContain('<TESTS>');
      
      // Text content should be same (minus streaming cursor)
      const finalText = finalContainer.textContent?.replace(/\s+/g, ' ').trim();
      const streamingText = streamingContainer.textContent?.replace(/\|$/, '').replace(/\s+/g, ' ').trim(); // Remove streaming cursor
      expect(finalText).toBe(streamingText);
    });
  });

  describe('Edge Cases', () => {
    test('handles empty content', () => {
      const message = createMessage('');
      render(<Message message={message} />);
      
      // Should not crash and render empty
      expect(screen.queryByText(/.+/)).not.toBeInTheDocument();
    });

    test('handles content with only XML tags', () => {
      const message = createMessage('<CODE></CODE><TESTS></TESTS>');
      render(<Message message={message} />);
      
      // Should remove all tags and be empty
      expect(screen.queryByText(/.+/)).not.toBeInTheDocument();
    });

    test('handles malformed XML tags', () => {
      const message = createMessage('Text <CODE unclosed and </TESTS> without opening');
      render(<Message message={message} />);
      
      const element = screen.getByText(/Text.*unclosed and.*without opening/);
      expect(element.textContent).not.toContain('<CODE');
      expect(element.textContent).not.toContain('</TESTS>');
    });

    test('handles nested angle brackets that are not XML tags', () => {
      const message = createMessage('Math: 5 < 10 and 15 > 3, using < and > operators');
      render(<Message message={message} />);
      
      expect(screen.getByText('Math: 5 < 10 and 15 > 3, using < and > operators')).toBeInTheDocument();
    });

    test('handles complex generic types in code during streaming', () => {
      const message = createMessage('Generic code:\n```ballerina\nMap<string, List<int>> data = {};');
      render(<Message message={message} isStreaming={true} />);
      
      const codeBlock = screen.getByTestId('code-block');
      expect(codeBlock.textContent).toContain('Map<string, List<int>>');
      expect(screen.queryByText('<string')).not.toBeInTheDocument(); // Shouldn't remove these as XML
    });
  });
});