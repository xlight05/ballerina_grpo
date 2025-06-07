import * as vscode from 'vscode';
import { 
  WebviewMessage, 
  ExtensionMessage,
  SendMessageRequest,
  InsertCodeRequest,
  ToggleCollapseRequest,
  RequestStateRequest,
  UserMessageResponse,
  StreamChunkResponse,
  StreamCompleteResponse,
  ErrorResponse,
  ToggleCollapseResponse,
  StateUpdateResponse
} from '../../shared/types/messages';
import { logger } from '../utils/logger';

export interface WebviewCommunicationEvents {
  sendMessage: (message: string) => Promise<void>;
  insertCode: (code: string) => Promise<void>;
  toggleCollapse: (collapsed: boolean) => Promise<void>;
  requestState: () => Promise<void>;
}

export class WebviewCommunication {
  private webview: vscode.Webview;
  private eventHandlers: Partial<WebviewCommunicationEvents>;
  private disposables: vscode.Disposable[] = [];
  private currentState: {
    isStreaming: boolean;
    collapsed: boolean;
    connectionStatus: 'connected' | 'disconnected' | 'connecting';
  };

  constructor(webview: vscode.Webview, eventHandlers: Partial<WebviewCommunicationEvents>) {
    this.webview = webview;
    this.eventHandlers = eventHandlers;
    this.currentState = {
      isStreaming: false,
      collapsed: false,
      connectionStatus: 'connected'
    };

    this.setupMessageHandling();
    logger.info('WebviewCommunication initialized');
  }

  private setupMessageHandling(): void {
    this.disposables.push(
      this.webview.onDidReceiveMessage(async (message: WebviewMessage) => {
        try {
          logger.debug('Received message from webview', { 
            type: message.type, 
            messageId: message.id,
            timestamp: message.timestamp 
          });

          await this.handleWebviewMessage(message);
        } catch (error) {
          logger.error('Error handling webview message', error instanceof Error ? error : new Error(String(error)), {
            messageType: message.type,
            messageId: message.id
          });

          this.sendError(`Failed to handle message: ${error instanceof Error ? error.message : String(error)}`, message.id);
        }
      })
    );
  }

  private async handleWebviewMessage(message: WebviewMessage): Promise<void> {
    switch (message.type) {
      case 'sendMessage':
        await this.handleSendMessage(message as SendMessageRequest);
        break;
      case 'insertCode':
        await this.handleInsertCode(message as InsertCodeRequest);
        break;
      case 'toggleCollapse':
        await this.handleToggleCollapse(message as ToggleCollapseRequest);
        break;
      case 'requestState':
        await this.handleRequestState(message as RequestStateRequest);
        break;
      default:
        logger.warn('Unknown message type received from webview', { type: (message as any).type });
    }
  }

  private async handleSendMessage(message: SendMessageRequest): Promise<void> {
    logger.debug('Handling send message request', { messageLength: message.message.length });
    
    this.currentState.isStreaming = true;
    this.sendUserMessage(message.message);
    
    if (this.eventHandlers.sendMessage) {
      await this.eventHandlers.sendMessage(message.message);
    } else {
      logger.warn('No sendMessage handler registered');
      this.sendError('No message handler available');
    }
  }

  private async handleInsertCode(message: InsertCodeRequest): Promise<void> {
    logger.debug('Handling insert code request', { codeLength: message.code.length });
    
    if (this.eventHandlers.insertCode) {
      await this.eventHandlers.insertCode(message.code);
    } else {
      logger.warn('No insertCode handler registered');
    }
  }

  private async handleToggleCollapse(message: ToggleCollapseRequest): Promise<void> {
    logger.debug('Handling toggle collapse request', { collapsed: message.collapsed });
    
    this.currentState.collapsed = message.collapsed;
    
    if (this.eventHandlers.toggleCollapse) {
      await this.eventHandlers.toggleCollapse(message.collapsed);
    }

    this.sendToggleCollapse(message.collapsed);
  }

  private async handleRequestState(message: RequestStateRequest): Promise<void> {
    logger.debug('Handling state request');
    this.sendStateUpdate();
  }

  // Methods to send messages to webview
  public sendUserMessage(message: string): void {
    const response: UserMessageResponse = {
      type: 'userMessage',
      message,
      timestamp: Date.now()
    };
    this.sendToWebview(response);
  }

  public sendStreamChunk(chunk: string, requestId?: string): void {
    const response: StreamChunkResponse = {
      type: 'streamChunk',
      chunk,
      requestId,
      timestamp: Date.now()
    };
    this.sendToWebview(response);
  }

  public sendStreamComplete(finalResponse: string, requestId?: string): void {
    this.currentState.isStreaming = false;
    const response: StreamCompleteResponse = {
      type: 'streamComplete',
      finalResponse,
      requestId,
      timestamp: Date.now()
    };
    this.sendToWebview(response);
  }

  public sendError(error: string, requestId?: string): void {
    this.currentState.isStreaming = false;
    const response: ErrorResponse = {
      type: 'error',
      error,
      requestId,
      timestamp: Date.now()
    };
    this.sendToWebview(response);
  }

  public sendToggleCollapse(collapsed: boolean): void {
    const response: ToggleCollapseResponse = {
      type: 'toggleCollapse',
      collapsed,
      timestamp: Date.now()
    };
    this.sendToWebview(response);
  }

  public sendStateUpdate(): void {
    const response: StateUpdateResponse = {
      type: 'stateUpdate',
      state: { ...this.currentState },
      timestamp: Date.now()
    };
    this.sendToWebview(response);
  }

  private sendToWebview(message: ExtensionMessage): void {
    try {
      logger.debug('Sending message to webview', { 
        type: message.type, 
        messageId: message.id,
        timestamp: message.timestamp 
      });
      
      this.webview.postMessage(message);
    } catch (error) {
      logger.error('Failed to send message to webview', error instanceof Error ? error : new Error(String(error)), {
        messageType: message.type
      });
    }
  }

  // State management
  public updateConnectionStatus(status: 'connected' | 'disconnected' | 'connecting'): void {
    if (this.currentState.connectionStatus !== status) {
      this.currentState.connectionStatus = status;
      logger.info('Connection status changed', { status });
      this.sendStateUpdate();
    }
  }

  public isStreaming(): boolean {
    return this.currentState.isStreaming;
  }

  public dispose(): void {
    logger.debug('Disposing WebviewCommunication');
    this.disposables.forEach(d => d.dispose());
    this.disposables = [];
  }
}