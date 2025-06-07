import React, { useState, useEffect, useRef, forwardRef, useImperativeHandle } from 'react';
import { MessageList } from './MessageList';
import { MessageInput } from './MessageInput';
import { useCommunication } from '../providers/CommunicationProvider';
import { useLogger } from '../providers/LoggingProvider';
import { ExtensionMessage } from '../../../shared/types/messages';
import './ChatContainer.css';

interface ChatMessage {
  id: string;
  content: string;
  isUser: boolean;
  isError?: boolean;
  timestamp: number;
}

export interface ChatContainerRef {
  clearChat: () => void;
}

export const ChatContainer = forwardRef<ChatContainerRef>((props, ref) => {
  const { state, onMessage } = useCommunication();
  const logger = useLogger();
  const [messages, setMessages] = useState<ChatMessage[]>([
    {
      id: 'welcome',
      content: "Hi! I'm your Ballerina code assistant. Ask me to generate Ballerina code from natural language descriptions.",
      isUser: false,
      timestamp: Date.now()
    }
  ]);
  const [currentStreamingMessage, setCurrentStreamingMessage] = useState<string | null>(null);
  const streamingMessageRef = useRef<string>('');

  // Expose clearChat function to parent component
  useImperativeHandle(ref, () => ({
    clearChat: () => {
      logger.info('Clearing chat history');
      setMessages([{
        id: 'welcome',
        content: "Hi! I'm your Ballerina code assistant. Ask me to generate Ballerina code from natural language descriptions.",
        isUser: false,
        timestamp: Date.now()
      }]);
      setCurrentStreamingMessage(null);
      streamingMessageRef.current = '';
    }
  }), [logger]);

  // Handle messages from extension
  useEffect(() => {
    const unsubscribe = onMessage((message: ExtensionMessage) => {
      logger.debug('Processing extension message in ChatContainer', { type: message.type });

      switch (message.type) {
        case 'userMessage':
          // Add user message to chat
          setMessages(prev => [...prev, {
            id: crypto.randomUUID(),
            content: message.message,
            isUser: true,
            timestamp: Date.now()
          }]);
          // Initialize streaming message
          streamingMessageRef.current = '';
          setCurrentStreamingMessage('');
          break;

        case 'streamChunk':
          // Accumulate streaming response
          streamingMessageRef.current += message.chunk;
          setCurrentStreamingMessage(streamingMessageRef.current);
          break;

        case 'streamComplete':
          // Finalize streaming message
          const finalContent = message.finalResponse || streamingMessageRef.current;
          setMessages(prev => [...prev, {
            id: crypto.randomUUID(),
            content: finalContent,
            isUser: false,
            timestamp: Date.now()
          }]);
          setCurrentStreamingMessage(null);
          streamingMessageRef.current = '';
          break;

        case 'error':
          // Add error message
          setMessages(prev => [...prev, {
            id: crypto.randomUUID(),
            content: message.error,
            isUser: false,
            isError: true,
            timestamp: Date.now()
          }]);
          setCurrentStreamingMessage(null);
          streamingMessageRef.current = '';
          break;
      }
    });

    return unsubscribe;
  }, [onMessage, logger]);

  return (
    <div className={`chat-container ${state.collapsed ? 'collapsed' : ''}`}>
      <MessageList 
        messages={messages} 
        streamingMessage={currentStreamingMessage}
        isStreaming={state.isStreaming}
      />
      <MessageInput disabled={state.isStreaming || !state.isConnected} />
    </div>
  );
});