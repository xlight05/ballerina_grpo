/**
 * VS Code webview API type definitions
 */

interface VsCodeApi {
  postMessage(message: any): void;
  getState(): any;
  setState(newState: any): void;
}

declare function acquireVsCodeApi(): VsCodeApi;

declare global {
  interface Window {
    vscode?: VsCodeApi;
  }
}