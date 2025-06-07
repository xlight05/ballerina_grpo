import React, { createContext, useContext } from 'react';
import { Logger } from '../../../shared/types/logging';
import { logger } from '../utils/logger';

const LoggingContext = createContext<Logger>(logger);

interface LoggingProviderProps {
  children: React.ReactNode;
}

export const LoggingProvider: React.FC<LoggingProviderProps> = ({ children }) => {
  return (
    <LoggingContext.Provider value={logger}>
      {children}
    </LoggingContext.Provider>
  );
};

export const useLogger = (): Logger => {
  const context = useContext(LoggingContext);
  if (!context) {
    throw new Error('useLogger must be used within a LoggingProvider');
  }
  return context;
};