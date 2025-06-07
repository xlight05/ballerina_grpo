import { BaseLogger, LogEntry, LogLevel } from '../../../shared/types/logging';

class WebviewLogger extends BaseLogger {
  constructor(minLevel: LogLevel = 'info') {
    super('webview', (entry: LogEntry) => {
      const timestamp = new Date(entry.timestamp).toISOString();
      const prefix = `[${timestamp}] [${entry.source.toUpperCase()}] [${entry.level.toUpperCase()}]`;
      
      const message = entry.context 
        ? `${prefix} ${entry.message} ${JSON.stringify(entry.context)}`
        : `${prefix} ${entry.message}`;

      switch (entry.level) {
        case 'debug':
          console.debug(message, entry.error);
          break;
        case 'info':
          console.info(message, entry.error);
          break;
        case 'warn':
          console.warn(message, entry.error);
          break;
        case 'error':
          console.error(message, entry.error);
          break;
      }
    }, minLevel);
  }
}

// Create singleton logger instance
export const logger = new WebviewLogger(
  process.env.NODE_ENV === 'development' ? 'debug' : 'info'
);