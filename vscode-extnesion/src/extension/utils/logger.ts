import * as vscode from 'vscode';
import { BaseLogger, LogEntry, LogLevel } from '../../shared/types/logging';

class ExtensionLogger extends BaseLogger {
  private outputChannel: vscode.OutputChannel;

  constructor(minLevel: LogLevel = 'info') {
    const outputChannel = vscode.window.createOutputChannel('CodeBoost Language Server');
    
    super('extension', (entry: LogEntry) => {
      const timestamp = new Date(entry.timestamp).toISOString();
      const prefix = `[${timestamp}] [${entry.source.toUpperCase()}] [${entry.level.toUpperCase()}]`;
      
      let message = `${prefix} ${entry.message}`;
      
      if (entry.context) {
        message += ` ${JSON.stringify(entry.context)}`;
      }
      
      if (entry.error) {
        message += `\nError: ${entry.error.message}`;
        if (entry.error.stack) {
          message += `\nStack: ${entry.error.stack}`;
        }
      }

      outputChannel.appendLine(message);
      
      // Also log to console in development
      if (process.env.NODE_ENV === 'development') {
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
      }
    }, minLevel);

    this.outputChannel = outputChannel;
  }

  show(): void {
    this.outputChannel.show();
  }

  dispose(): void {
    this.outputChannel.dispose();
  }
}

// Create singleton logger instance
export const logger = new ExtensionLogger(
  process.env.NODE_ENV === 'development' ? 'debug' : 'info'
);