import React, { useState } from 'react';
import { useCommunication } from '../providers/CommunicationProvider';
import { useLogger } from '../providers/LoggingProvider';
import './CodeBlock.css';

interface CodeBlockProps {
  code: string;
  language?: string;
  blockType?: 'code' | 'tests';
}

export const CodeBlock: React.FC<CodeBlockProps> = ({ code, language = 'ballerina', blockType }) => {
  const { insertCode } = useCommunication();
  const logger = useLogger();
  const [copyStatus, setCopyStatus] = useState<'idle' | 'copying' | 'copied' | 'error'>('idle');

  const handleInsertCode = async () => {
    try {
      logger.debug('Inserting code into editor', { codeLength: code.length });
      await insertCode(code);
    } catch (error) {
      logger.error('Failed to insert code', error instanceof Error ? error : new Error(String(error)));
    }
  };

  const handleCopyCode = async () => {
    setCopyStatus('copying');
    try {
      await navigator.clipboard.writeText(code);
      logger.debug('Code copied to clipboard', { codeLength: code.length });
      setCopyStatus('copied');
      setTimeout(() => setCopyStatus('idle'), 2000);
    } catch (error) {
      logger.error('Failed to copy code to clipboard', error instanceof Error ? error : new Error(String(error)));
      setCopyStatus('error');
      setTimeout(() => setCopyStatus('idle'), 2000);
    }
  };

  const getButtonText = () => {
    switch (copyStatus) {
      case 'copying': return 'Copying...';
      case 'copied': return 'Copied!';
      case 'error': return 'Error';
      default: return 'Copy';
    }
  };

  const getBlockTypeLabel = () => {
    switch (blockType) {
      case 'code': return 'Code';
      case 'tests': return 'Tests';
      default: return null;
    }
  };

  return (
    <div className={`code-block ${blockType ? `code-block--${blockType}` : ''}`}>
      <div className="code-header">
        {blockType && (
          <span className={`block-type-label block-type-label--${blockType}`}>
            {getBlockTypeLabel()}
          </span>
        )}
        <div className="code-actions">
          <button 
            className="code-action-btn"
            onClick={handleInsertCode}
            title="Insert code into active editor"
          >
            Insert
          </button>
          <button 
            className="code-action-btn"
            onClick={handleCopyCode}
            title="Copy code to clipboard"
            disabled={copyStatus === 'copying'}
          >
            {getButtonText()}
          </button>
        </div>
      </div>
      <pre className="code-content">
        <code className={`language-${language}`}>
          {code}
        </code>
      </pre>
    </div>
  );
};