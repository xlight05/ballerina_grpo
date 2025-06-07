import * as vscode from 'vscode';
import * as path from 'path';
import { LangserveManager } from '../langserve/LangserveManager';
import { WebviewCommunication } from './WebviewCommunication';
import { logger } from '../utils/logger';

export class ChatProvider implements vscode.WebviewViewProvider {
    public static readonly viewType = 'codeBoostChat';
    private _view?: vscode.WebviewView;
    private _context: vscode.ExtensionContext;
    private _langserveManager: LangserveManager;
    private _communication?: WebviewCommunication;

    constructor(context: vscode.ExtensionContext, langserveManager: LangserveManager) {
        this._context = context;
        this._langserveManager = langserveManager;
        logger.info('ChatProvider initialized');
    }

    public resolveWebviewView(
        webviewView: vscode.WebviewView,
        context: vscode.WebviewViewResolveContext,
        _token: vscode.CancellationToken,
    ) {
        logger.info('Resolving webview view');
        this._view = webviewView;

        webviewView.webview.options = {
            enableScripts: true,
            localResourceRoots: [
                this._context.extensionUri
            ]
        };

        try {
            webviewView.webview.html = this._getHtmlForWebview(webviewView.webview);
            logger.info('Webview HTML set successfully');
        } catch (error) {
            logger.error('Failed to set webview HTML', error instanceof Error ? error : new Error(String(error)));
            return;
        }

        // Set up communication layer
        this._communication = new WebviewCommunication(webviewView.webview, {
            sendMessage: this._handleUserMessage.bind(this),
            insertCode: this._insertCodeIntoEditor.bind(this),
            toggleCollapse: this._handleToggleCollapse.bind(this),
            requestState: this._handleRequestState.bind(this)
        });

        // Handle webview disposal
        webviewView.onDidDispose(() => {
            logger.info('Webview disposed');
            this._communication?.dispose();
            this._communication = undefined;
            this._view = undefined;
        });

        logger.info('Webview view resolved successfully');
    }

    public async show() {
        if (this._view) {
            this._view.show?.(true);
            logger.debug('Showing chat view');
        } else {
            // If the view isn't initialized, try to reveal the CodeBoost sidebar and focus the view
            logger.debug('View not initialized, revealing CodeBoost sidebar');
            try {
                await vscode.commands.executeCommand('workbench.view.extension.codeBoostSidebar');
                await vscode.commands.executeCommand('codeBoostChat.focus');
            } catch (error) {
                logger.warn('Could not reveal chat view', error instanceof Error ? error : new Error(String(error)));
                vscode.window.showInformationMessage('Please check the CodeBoost sidebar (activity bar icon) for the chat interface');
            }
        }
    }

    public toggle() {
        if (this._communication) {
            // The toggle state is managed by the webview itself
            logger.debug('Toggle request received');
        } else {
            logger.warn('Cannot toggle - communication not initialized');
        }
    }

    private async _handleUserMessage(message: string): Promise<void> {
        if (!this._communication) {
            logger.error('Cannot handle user message - communication not initialized');
            return;
        }

        logger.info('Handling user message', { messageLength: message.length });

        try {
            // Connection is working fine during streaming, so keep it as connected
            // Only set to connecting briefly if we need to establish connection
            
            const response = await this._langserveManager.streamCodeGeneration(message, (chunk) => {
                logger.debug('Received stream chunk', { chunkLength: chunk.length });
                this._communication?.sendStreamChunk(chunk);
            });

            this._communication.sendStreamComplete(response);
            this._communication.updateConnectionStatus('connected');
            
            logger.info('User message handled successfully', { responseLength: response.length });
        } catch (error) {
            const errorMessage = error instanceof Error ? error.message : String(error);
            logger.error('Error handling user message', error instanceof Error ? error : new Error(String(error)));
            this._communication.sendError(`Error: ${errorMessage}`);
            this._communication.updateConnectionStatus('disconnected');
        }
    }

    private async _insertCodeIntoEditor(code: string): Promise<void> {
        logger.debug('Inserting code into editor', { codeLength: code.length });

        try {
            const editor = vscode.window.activeTextEditor;
            if (editor) {
                const selection = editor.selection;
                await editor.edit(editBuilder => {
                    editBuilder.replace(selection, code);
                });
                logger.info('Code inserted into active editor');
            } else {
                const doc = await vscode.workspace.openTextDocument({
                    content: code,
                    language: 'ballerina'
                });
                await vscode.window.showTextDocument(doc);
                logger.info('Code inserted into new document');
            }
        } catch (error) {
            logger.error('Failed to insert code into editor', error instanceof Error ? error : new Error(String(error)));
            throw error;
        }
    }

    private async _handleToggleCollapse(collapsed: boolean): Promise<void> {
        logger.debug('Handle toggle collapse', { collapsed });
        // The webview manages its own collapse state
        // This is just for logging and potential future extension-side state management
    }

    private async _handleRequestState(): Promise<void> {
        logger.debug('Handle state request');
        if (this._communication) {
            const isConnected = this._langserveManager.isRunning();
            this._communication.updateConnectionStatus(isConnected ? 'connected' : 'disconnected');
        }
    }

    private _getHtmlForWebview(webview: vscode.Webview): string {
        try {
            // Get the built webview assets
            const webviewPath = path.join(this._context.extensionPath, 'out', 'webview');
            const mainJsPath = vscode.Uri.file(path.join(webviewPath, 'main.js'));
            const mainJsUri = webview.asWebviewUri(mainJsPath);

            logger.debug('Loading webview from built assets', { 
                webviewPath, 
                mainJsUri: mainJsUri.toString() 
            });

            return `<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="Content-Security-Policy" content="default-src 'none'; script-src ${webview.cspSource} 'unsafe-inline'; style-src ${webview.cspSource} 'unsafe-inline'; font-src ${webview.cspSource};">
    <title>CodeBoost Chat</title>
    <style>
        html, body {
            margin: 0;
            padding: 0;
            height: 100%;
            width: 100%;
            font-family: var(--vscode-font-family);
            font-size: var(--vscode-font-size);
            font-weight: var(--vscode-font-weight);
            color: var(--vscode-foreground);
            background-color: var(--vscode-editor-background);
            overflow: hidden;
        }
        
        #root {
            height: 100%;
            width: 100%;
            display: flex;
            flex-direction: column;
        }
        
        /* Fallback styles in case React app fails to load */
        .loading-fallback {
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100%;
            color: var(--vscode-descriptionForeground);
            font-style: italic;
        }
    </style>
</head>
<body>
    <div id="root">
        <div class="loading-fallback">
            Loading CodeBoost Chat...
        </div>
    </div>
    <script src="${mainJsUri}"></script>
    <script>
        // Error handling for React app loading
        window.addEventListener('error', function(e) {
            console.error('Webview error:', e.error);
            const root = document.getElementById('root');
            if (root && root.innerHTML.includes('Loading CodeBoost Chat...')) {
                root.innerHTML = '<div class="loading-fallback" style="color: var(--vscode-errorForeground);">Failed to load CodeBoost Chat. Check the output panel for details.</div>';
            }
        });
        
        // Debug logging for webview
        console.log('CodeBoost webview loaded');
    </script>
</body>
</html>`;
        } catch (error) {
            logger.error('Error generating webview HTML', error instanceof Error ? error : new Error(String(error)));
            throw error;
        }
    }
}