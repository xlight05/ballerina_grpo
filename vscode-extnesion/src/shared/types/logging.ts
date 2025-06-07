/**
 * Shared logging types and utilities
 */

export type LogLevel = 'debug' | 'info' | 'warn' | 'error';

export interface LogEntry {
  level: LogLevel;
  message: string;
  timestamp: number;
  source: 'extension' | 'webview' | 'langserver' | 'communication';
  context?: Record<string, any>;
  error?: Error;
}

export interface Logger {
  debug(message: string, context?: Record<string, any>): void;
  info(message: string, context?: Record<string, any>): void;
  warn(message: string, context?: Record<string, any>): void;
  error(message: string, error?: Error, context?: Record<string, any>): void;
}

export class BaseLogger implements Logger {
  constructor(
    private source: LogEntry['source'],
    private outputFn: (entry: LogEntry) => void,
    private minLevel: LogLevel = 'info'
  ) {}

  private shouldLog(level: LogLevel): boolean {
    const levels: LogLevel[] = ['debug', 'info', 'warn', 'error'];
    return levels.indexOf(level) >= levels.indexOf(this.minLevel);
  }

  private log(level: LogLevel, message: string, error?: Error, context?: Record<string, any>): void {
    if (!this.shouldLog(level)) {
      return;
    }

    const entry: LogEntry = {
      level,
      message,
      timestamp: Date.now(),
      source: this.source,
      context,
      error
    };

    this.outputFn(entry);
  }

  debug(message: string, context?: Record<string, any>): void {
    this.log('debug', message, undefined, context);
  }

  info(message: string, context?: Record<string, any>): void {
    this.log('info', message, undefined, context);
  }

  warn(message: string, context?: Record<string, any>): void {
    this.log('warn', message, undefined, context);
  }

  error(message: string, error?: Error, context?: Record<string, any>): void {
    this.log('error', message, error, context);
  }
}