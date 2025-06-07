import React from 'react';
import { CodeBlock } from './CodeBlock';
import clsx from 'clsx';
import './Message.css';

interface ChatMessage {
  id: string;
  content: string;
  isUser: boolean;
  isError?: boolean;
  timestamp: number;
}

interface MessageProps {
  message: ChatMessage;
  isStreaming?: boolean;
}

export const Message: React.FC<MessageProps> = ({ message, isStreaming }) => {
  const renderContent = (content: string) => {
    // Enhanced regex to handle XML tags with code blocks
    // Matches <CODE>```ballerina or <TESTS>```ballerina patterns, hiding the XML tags
    const xmlCodeBlockRegex = /<(CODE|TESTS)>```(ballerina|bal)?\n?([\s\S]*?)```/g;
    // Fallback regex for standard code blocks without XML tags
    const standardCodeBlockRegex = /```(ballerina|bal)?\n?([\s\S]*?)```/g;
    
    const parts = [];
    let lastIndex = 0;
    let match;

    // First, try to match XML-wrapped code blocks
    const contentWithXmlBlocks = content.replace(xmlCodeBlockRegex, (fullMatch, blockType, language, code) => {
      return `__XML_CODE_BLOCK_${blockType}_${Date.now()}_${Math.random()}__${code.trim()}__END_XML_CODE_BLOCK__`;
    });

    // Process XML code blocks
    const xmlCodeBlocks: Array<{ type: string, code: string, placeholder: string }> = [];
    content.replace(xmlCodeBlockRegex, (fullMatch, blockType, language, code) => {
      const placeholder = `__XML_CODE_BLOCK_${blockType}_${Date.now()}_${Math.random()}__${code.trim()}__END_XML_CODE_BLOCK__`;
      xmlCodeBlocks.push({
        type: blockType,
        code: code.trim(),
        placeholder: placeholder
      });
      return placeholder;
    });

    // Now process the content, replacing both XML blocks and standard code blocks
    let processedContent = content;
    
    // Handle XML code blocks first
    while ((match = xmlCodeBlockRegex.exec(content)) !== null) {
      // Add text before the code block
      if (match.index > lastIndex) {
        const textContent = content.slice(lastIndex, match.index);
        if (textContent.trim()) {
          parts.push(
            <span key={`text-${lastIndex}`} className="message-text">
              {textContent}
            </span>
          );
        }
      }

      // Add the code block with type information
      const [fullMatch, blockType, language, code] = match;
      parts.push(
        <CodeBlock 
          key={`xml-code-${match.index}`}
          code={code.trim()}
          language={language || 'ballerina'}
          blockType={blockType.toLowerCase() as 'code' | 'tests'}
        />
      );

      lastIndex = match.index + fullMatch.length;
    }

    // Reset regex for second pass on remaining content
    xmlCodeBlockRegex.lastIndex = 0;
    
    // If we found XML code blocks, process remaining content
    if (parts.length > 0) {
      // Add remaining text after the last XML code block
      if (lastIndex < content.length) {
        const textContent = content.slice(lastIndex);
        if (textContent.trim()) {
          parts.push(
            <span key={`text-${lastIndex}-final`} className="message-text">
              {textContent}
            </span>
          );
        }
      }
      return parts;
    }

    // Fallback: handle standard code blocks (without XML tags)
    lastIndex = 0;
    while ((match = standardCodeBlockRegex.exec(content)) !== null) {
      // Add text before the code block
      if (match.index > lastIndex) {
        const textContent = content.slice(lastIndex, match.index);
        if (textContent.trim()) {
          parts.push(
            <span key={`text-${lastIndex}`} className="message-text">
              {textContent}
            </span>
          );
        }
      }

      // Add the code block
      const [, language, code] = match;
      parts.push(
        <CodeBlock 
          key={`code-${match.index}`}
          code={code.trim()}
          language={language || 'ballerina'}
        />
      );

      lastIndex = match.index + match[0].length;
    }

    // Add remaining text after the last standard code block
    if (lastIndex < content.length) {
      const textContent = content.slice(lastIndex);
      if (textContent.trim()) {
        parts.push(
          <span key={`text-${lastIndex}`} className="message-text">
            {textContent}
          </span>
        );
      }
    }

    // If no code blocks found, return the content as text
    if (parts.length === 0) {
      return <span className="message-text">{content}</span>;
    }

    return parts;
  };

  return (
    <div className={clsx(
      'message',
      {
        'user-message': message.isUser,
        'assistant-message': !message.isUser && !message.isError,
        'error-message': message.isError,
        'streaming': isStreaming
      }
    )}>
      <div className="message-content">
        {renderContent(message.content)}
      </div>
      {isStreaming && (
        <div className="streaming-cursor">|</div>
      )}
    </div>
  );
};