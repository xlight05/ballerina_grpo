import React, { useState, useRef, useEffect } from 'react';
import { useCommunication } from '../providers/CommunicationProvider';
import { useLogger } from '../providers/LoggingProvider';
import './MessageInput.css';

interface MessageInputProps {
  disabled?: boolean;
}

export const MessageInput: React.FC<MessageInputProps> = ({ disabled = false }) => {
  const { sendMessage } = useCommunication();
  const logger = useLogger();
  const [inputValue, setInputValue] = useState('');
  const [isSending, setIsSending] = useState(false);
  const inputRef = useRef<HTMLInputElement>(null);

  const handleSendMessage = async () => {
    const message = inputValue.trim();
    if (!message || isSending || disabled) {
      return;
    }

    try {
      setIsSending(true);
      logger.debug('Sending user message', { messageLength: message.length });
      await sendMessage(message);
      setInputValue('');
      
      // Focus input after sending
      setTimeout(() => {
        inputRef.current?.focus();
      }, 100);
    } catch (error) {
      logger.error('Failed to send message', error instanceof Error ? error : new Error(String(error)));
    } finally {
      setIsSending(false);
    }
  };

  const handleKeyDown = (e: React.KeyboardEvent<HTMLInputElement>) => {
    if (e.key === 'Enter' && !e.shiftKey) {
      e.preventDefault();
      handleSendMessage();
    }
  };

  const isButtonDisabled = disabled || isSending || !inputValue.trim();

  // Auto-focus input when enabled
  useEffect(() => {
    if (!disabled && inputRef.current) {
      inputRef.current.focus();
    }
  }, [disabled]);

  return (
    <div className="message-input-container">
      <div className="input-wrapper">
        <input
          ref={inputRef}
          type="text"
          className="message-input"
          placeholder={disabled ? 'Disconnected...' : 'Ask me to generate Ballerina code...'}
          value={inputValue}
          onChange={(e) => setInputValue(e.target.value)}
          onKeyDown={handleKeyDown}
          disabled={disabled}
          maxLength={1000}
        />
        <button 
          className="send-btn"
          onClick={handleSendMessage}
          disabled={isButtonDisabled}
          title={isButtonDisabled ? 'Enter a message to send' : 'Send message (Enter)'}
        >
          {isSending ? 'Sending...' : 'Send'}
        </button>
      </div>
      {inputValue.length > 800 && (
        <div className="input-hint">
          {inputValue.length}/1000 characters
        </div>
      )}
    </div>
  );
};