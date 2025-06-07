import React, { useEffect, useRef } from 'react';
import { ChatContainer, ChatContainerRef } from './components/ChatContainer';
import { Header } from './components/Header';
import { useCommunication } from './providers/CommunicationProvider';
import { useLogger } from './providers/LoggingProvider';
import './App.css';

export const App: React.FC = () => {
  const { state, requestState } = useCommunication();
  const logger = useLogger();
  const chatContainerRef = useRef<ChatContainerRef>(null);

  // Request initial state when component mounts
  useEffect(() => {
    logger.info('App component mounted');
    requestState().catch(error => {
      logger.error('Failed to request initial state', error instanceof Error ? error : new Error(String(error)));
    });
  }, [logger, requestState]);

  // Log connection state changes
  useEffect(() => {
    logger.info('Connection state changed', { isConnected: state.isConnected });
  }, [state.isConnected, logger]);

  const handleClearChat = () => {
    chatContainerRef.current?.clearChat();
  };

  return (
    <div className="app">
      <Header onClearChat={handleClearChat} />
      <ChatContainer ref={chatContainerRef} />
      {!state.isConnected && !state.isStreaming && (
        <div className="connection-status">
          <span className="connection-indicator">⚠️ Disconnected from extension</span>
        </div>
      )}
    </div>
  );
};