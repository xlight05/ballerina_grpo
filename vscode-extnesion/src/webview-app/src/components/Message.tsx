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
    // Pre-process content to extract code blocks and remove all XML tags
    const processedContent = preprocessContent(content, isStreaming || false);
    return parseContentIntoElements(processedContent, isStreaming || false);
  };

  // Pre-process content to extract code blocks and remove all XML tags
  const preprocessContent = (content: string, streaming: boolean): string => {
    let processedContent = content;
    
    // Step 1: Extract code blocks from XML-wrapped patterns and convert to standard format
    // Handle patterns like <CODE>```ballerina...code...```</CODE> or <TESTS>```...```</TESTS>
    const xmlCodeBlockPattern = /<(CODE|TESTS)>```(ballerina|bal)?\n?([\s\S]*?)```\s*<\/\1>/gi;
    
    processedContent = processedContent.replace(xmlCodeBlockPattern, (match, blockType, language, code) => {
      // Convert XML-wrapped code blocks to standard markdown format
      const lang = language || 'ballerina';
      return `\`\`\`${lang}\n${code.trim()}\n\`\`\``;
    });
    
    // Step 2: Remove XML tags but be more precise to avoid removing valid code content
    // This removes standalone tags like <CODE>, </CODE>, <TESTS>, </TESTS>, etc.
    const xmlTagPatterns = [
      // Complete XML tags (more precise matching)
      /(?:^|\s)<\/?CODE(?:\s[^>]*)?>(?=\s|$)/gi,      // <CODE> or </CODE> with word boundaries
      /(?:^|\s)<\/?TESTS(?:\s[^>]*)?>(?=\s|$)/gi,     // <TESTS> or </TESTS> with word boundaries
      
      // Standalone partial XML tags (only when clearly XML-like)
      /(?:^|\s)<\/?COD>(?=\s|$)/gi,                   // <COD> or </COD> (complete partial tags)
      /(?:^|\s)<\/?CO>(?=\s|$)/gi,                    // <CO> or </CO>
      /(?:^|\s)<\/?TEST>(?=\s|$)/gi,                  // <TEST> or </TEST>
      /(?:^|\s)<\/?TES>(?=\s|$)/gi,                   // <TES> or </TES>
      /(?:^|\s)<\/?TE>(?=\s|$)/gi,                    // <TE> or </TE>
      
      // Very specific patterns for single character tags that are clearly XML
      /(?:^|\s)<C>(?=\s|$)/gi,                        // <C> (but not <C in code like <C++)
      /(?:^|\s)<\/C>(?=\s|$)/gi,                      // </C>
      /(?:^|\s)<T>(?=\s|$)/gi,                        // <T> (but not <T in code like <T>)
      /(?:^|\s)<\/T>(?=\s|$)/gi                       // </T>
    ];
    
    for (const pattern of xmlTagPatterns) {
      processedContent = processedContent.replace(pattern, '');
    }
    
    // Step 3: During streaming, only remove incomplete XML tags (preserve code blocks)
    if (streaming) {
      // Only remove incomplete XML tags at the end, but preserve code content
      const incompleteXmlPatterns = [
        /<(CODE|TESTS|COD|CO|C|TEST|TES|TE|T)(?:\s[^>]*)?$/,  // Incomplete XML tags like <CODE, <COD, <C
        /<\/(?:CODE|TESTS|COD|CO|C|TEST|TES|TE|T)$/,          // Incomplete closing tags like </CODE, </COD
        /<\/?$/,                                               // Just < or </
        /<$/                                                   // Just <
      ];
      
      for (const pattern of incompleteXmlPatterns) {
        processedContent = processedContent.replace(pattern, '');
      }
      
      // Special handling: if we have a trailing ``` that's likely from an incomplete code block, 
      // only remove it if it's not preceded by actual code content
      const trailingCodeBlockPattern = /\n```\s*$/;
      if (trailingCodeBlockPattern.test(processedContent)) {
        // Only remove trailing ``` if there's no code content before it
        const beforeTripleBacktick = processedContent.replace(/\n```\s*$/, '');
        const hasCodeContent = /```[a-zA-Z]*\n[\s\S]*/.test(beforeTripleBacktick);
        if (!hasCodeContent) {
          processedContent = processedContent.replace(trailingCodeBlockPattern, '');
        }
      }
    }
    
    // Step 4: Clean up extra whitespace
    processedContent = processedContent.replace(/\n\n\n+/g, '\n\n').trim();
    
    return processedContent;
  };

  // Parse content into React elements with code blocks
  const parseContentIntoElements = (content: string, streaming: boolean) => {
    const parts = [];
    let lastIndex = 0;
    
    // Handle both complete and incomplete code blocks during streaming
    const codeBlockRegex = streaming 
      ? /```(ballerina|bal)?\n?([\s\S]*?)(?:```|$)/g  // During streaming: match incomplete blocks too
      : /```(ballerina|bal)?\n?([\s\S]*?)```/g;       // Final: only complete blocks
    
    let match;
    while ((match = codeBlockRegex.exec(content)) !== null) {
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
      const [fullMatch, language, code] = match;
      const isComplete = fullMatch.endsWith('```');
      
      // Only show code blocks that have actual content (not just whitespace)
      if (code && code.trim()) {
        parts.push(
          <CodeBlock 
            key={`code-${match.index}`}
            code={code.trim()}
            language={language || 'ballerina'}
          />
        );
      } else if (streaming && !isComplete) {
        // During streaming, if we have an incomplete code block with just the opening,
        // don't show it yet (wait for actual code content)
        continue;
      }

      lastIndex = match.index + match[0].length;
    }

    // Add final remaining text
    if (lastIndex < content.length) {
      const textContent = content.slice(lastIndex);
      if (textContent.trim()) {
        parts.push(
          <span key={`final-text-${lastIndex}`} className="message-text">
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