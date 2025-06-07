/**
 * Shared message types for communication between VS Code extension and webview
 */

export interface BaseMessage {
  id?: string;
  timestamp?: number;
}

// Messages sent from webview to extension
export interface WebviewToExtensionMessage extends BaseMessage {
  type: 'sendMessage' | 'insertCode' | 'toggleCollapse' | 'requestState';
}

export interface SendMessageRequest extends WebviewToExtensionMessage {
  type: 'sendMessage';
  message: string;
}

export interface InsertCodeRequest extends WebviewToExtensionMessage {
  type: 'insertCode';
  code: string;
}

export interface ToggleCollapseRequest extends WebviewToExtensionMessage {
  type: 'toggleCollapse';
  collapsed: boolean;
}

export interface RequestStateRequest extends WebviewToExtensionMessage {
  type: 'requestState';
}

// Messages sent from extension to webview
export interface ExtensionToWebviewMessage extends BaseMessage {
  type: 'userMessage' | 'streamChunk' | 'streamComplete' | 'error' | 'toggleCollapse' | 'stateUpdate';
}

export interface UserMessageResponse extends ExtensionToWebviewMessage {
  type: 'userMessage';
  message: string;
}

export interface StreamChunkResponse extends ExtensionToWebviewMessage {
  type: 'streamChunk';
  chunk: string;
  requestId?: string;
}

export interface StreamCompleteResponse extends ExtensionToWebviewMessage {
  type: 'streamComplete';
  finalResponse: string;
  requestId?: string;
}

export interface ErrorResponse extends ExtensionToWebviewMessage {
  type: 'error';
  error: string;
  requestId?: string;
}

export interface ToggleCollapseResponse extends ExtensionToWebviewMessage {
  type: 'toggleCollapse';
  collapsed: boolean;
}

export interface StateUpdateResponse extends ExtensionToWebviewMessage {
  type: 'stateUpdate';
  state: {
    isStreaming: boolean;
    collapsed: boolean;
    connectionStatus: 'connected' | 'disconnected' | 'connecting';
  };
}

// LSP Streaming Notifications (sent from Language Server to client)
export interface StreamChunkNotification {
  chunk: string;
  requestId: string;
}

export interface StreamCompleteNotification {
  finalResponse: string;
  requestId: string;
}

export interface StreamErrorNotification {
  error: string;
  requestId: string;
}

// Union types for type safety
export type WebviewMessage = SendMessageRequest | InsertCodeRequest | ToggleCollapseRequest | RequestStateRequest;
export type ExtensionMessage = UserMessageResponse | StreamChunkResponse | StreamCompleteResponse | ErrorResponse | ToggleCollapseResponse | StateUpdateResponse;