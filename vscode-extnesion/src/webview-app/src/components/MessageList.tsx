import React, { useEffect, useRef } from 'react';
import { Message } from './Message';
import { StreamingIndicator } from './StreamingIndicator';
import './MessageList.css';

interface ChatMessage {
  id: string;
  content: string;
  isUser: boolean;
  isError?: boolean;
  timestamp: number;
}

interface MessageListProps {
  messages: ChatMessage[];
  streamingMessage: string | null;
  isStreaming: boolean;
}

export const MessageList: React.FC<MessageListProps> = ({ 
  messages, 
  streamingMessage, 
  isStreaming 
}) => {
  const messagesEndRef = useRef<HTMLDivElement>(null);

  // Auto-scroll to bottom when new messages arrive
  useEffect(() => {
    messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [messages, streamingMessage]);

  return (
    <div className="message-list">
      <div className="messages">
        {messages.map(message => (
          <Message 
            key={message.id} 
            message={message} 
          />
        ))}
        {streamingMessage && (
          <Message 
            message={{
              id: 'streaming',
              content: streamingMessage,
              isUser: false,
              timestamp: Date.now()
            }}
            isStreaming={true}
          />
        )}
        {isStreaming && !streamingMessage && (
          <StreamingIndicator />
        )}
        <div ref={messagesEndRef} />
      </div>
    </div>
  );
};