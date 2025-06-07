import React, { createContext, useContext, useEffect, useState, useCallback } from 'react';
import { 
  WebviewMessage, 
  ExtensionMessage, 
  SendMessageRequest, 
  InsertCodeRequest,
  ToggleCollapseRequest,
  RequestStateRequest
} from '../../../shared/types/messages';
import { useLogger } from './LoggingProvider';

interface CommunicationState {
  isConnected: boolean;
  isStreaming: boolean;
  collapsed: boolean;
}

interface CommunicationContextType {
  state: CommunicationState;
  sendMessage: (message: string) => Promise<void>;
  insertCode: (code: string) => Promise<void>;
  toggleCollapse: (collapsed: boolean) => Promise<void>;
  requestState: () => Promise<void>;
  onMessage: (handler: (message: ExtensionMessage) => void) => () => void;
}

const CommunicationContext = createContext<CommunicationContextType | null>(null);

interface CommunicationProviderProps {
  children: React.ReactNode;
}

export const CommunicationProvider: React.FC<CommunicationProviderProps> = ({ children }) => {
  const logger = useLogger();
  const [vscode, setVscode] = useState<any>(null);
  const [messageHandlers, setMessageHandlers] = useState<Set<(message: ExtensionMessage) => void>>(new Set());
  
  const [state, setState] = useState<CommunicationState>({
    isConnected: false,
    isStreaming: false,
    collapsed: false
  });

  // Initialize VS Code API
  useEffect(() => {
    try {
      const vsCodeApi = acquireVsCodeApi();
      setVscode(vsCodeApi);
      setState(prev => ({ ...prev, isConnected: true }));
      logger.info('VS Code API acquired successfully');
    } catch (error) {
      logger.error('Failed to acquire VS Code API', error instanceof Error ? error : new Error(String(error)));
      setState(prev => ({ ...prev, isConnected: false }));
    }
  }, [logger]);

  // Handle messages from extension
  useEffect(() => {
    const handleMessage = (event: MessageEvent) => {
      try {
        const message: ExtensionMessage = event.data;
        logger.debug('Received message from extension', { type: message.type, messageId: message.id });

        // Update internal state based on message
        switch (message.type) {
          case 'streamChunk':
            setState(prev => ({ ...prev, isStreaming: true }));
            break;
          case 'streamComplete':
          case 'error':
            setState(prev => ({ ...prev, isStreaming: false }));
            break;
          case 'toggleCollapse':
            setState(prev => ({ ...prev, collapsed: message.collapsed }));
            break;
          case 'stateUpdate':
            setState(prev => ({ 
              ...prev, 
              isStreaming: message.state.isStreaming,
              collapsed: message.state.collapsed,
              isConnected: message.state.connectionStatus === 'connected'
            }));
            break;
        }

        // Notify all handlers
        messageHandlers.forEach(handler => {
          try {
            handler(message);
          } catch (error) {
            logger.error('Error in message handler', error instanceof Error ? error : new Error(String(error)));
          }
        });
      } catch (error) {
        logger.error('Error processing message from extension', error instanceof Error ? error : new Error(String(error)));
      }
    };

    window.addEventListener('message', handleMessage);
    return () => window.removeEventListener('message', handleMessage);
  }, [messageHandlers, logger]);

  const sendToExtension = useCallback((message: WebviewMessage): Promise<void> => {
    return new Promise((resolve, reject) => {
      if (!vscode) {
        const error = new Error('VS Code API not available');
        logger.error('Cannot send message - VS Code API not available', error);
        reject(error);
        return;
      }

      try {
        const messageWithMetadata = {
          ...message,
          id: crypto.randomUUID(),
          timestamp: Date.now()
        };

        logger.debug('Sending message to extension', { type: message.type, messageId: messageWithMetadata.id });
        vscode.postMessage(messageWithMetadata);
        resolve();
      } catch (error) {
        logger.error('Failed to send message to extension', error instanceof Error ? error : new Error(String(error)));
        reject(error);
      }
    });
  }, [vscode, logger]);

  const sendMessage = useCallback(async (message: string): Promise<void> => {
    const request: SendMessageRequest = {
      type: 'sendMessage',
      message
    };
    return sendToExtension(request);
  }, [sendToExtension]);

  const insertCode = useCallback(async (code: string): Promise<void> => {
    const request: InsertCodeRequest = {
      type: 'insertCode',
      code
    };
    return sendToExtension(request);
  }, [sendToExtension]);

  const toggleCollapse = useCallback(async (collapsed: boolean): Promise<void> => {
    const request: ToggleCollapseRequest = {
      type: 'toggleCollapse',
      collapsed
    };
    return sendToExtension(request);
  }, [sendToExtension]);

  const requestState = useCallback(async (): Promise<void> => {
    const request: RequestStateRequest = {
      type: 'requestState'
    };
    return sendToExtension(request);
  }, [sendToExtension]);

  const onMessage = useCallback((handler: (message: ExtensionMessage) => void): (() => void) => {
    setMessageHandlers(prev => new Set([...prev, handler]));
    
    return () => {
      setMessageHandlers(prev => {
        const newSet = new Set(prev);
        newSet.delete(handler);
        return newSet;
      });
    };
  }, []);

  const contextValue: CommunicationContextType = {
    state,
    sendMessage,
    insertCode,
    toggleCollapse,
    requestState,
    onMessage
  };

  return (
    <CommunicationContext.Provider value={contextValue}>
      {children}
    </CommunicationContext.Provider>
  );
};

export const useCommunication = (): CommunicationContextType => {
  const context = useContext(CommunicationContext);
  if (!context) {
    throw new Error('useCommunication must be used within a CommunicationProvider');
  }
  return context;
};