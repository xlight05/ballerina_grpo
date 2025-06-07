import React from 'react';
import ReactDOM from 'react-dom/client';
import { App } from './App';
import { CommunicationProvider } from './providers/CommunicationProvider';
import { LoggingProvider } from './providers/LoggingProvider';

const root = ReactDOM.createRoot(document.getElementById('root')!);

root.render(
  <React.StrictMode>
    <LoggingProvider>
      <CommunicationProvider>
        <App />
      </CommunicationProvider>
    </LoggingProvider>
  </React.StrictMode>
);