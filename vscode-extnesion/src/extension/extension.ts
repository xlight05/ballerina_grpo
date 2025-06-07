import * as vscode from 'vscode';
import { ChatProvider } from './webview/ChatProvider';
import { LangserveManager } from './langserve/LangserveManager';
import { logger } from './utils/logger';

let chatProvider: ChatProvider | undefined;
let langserveManager: LangserveManager | undefined;

export function activate(context: vscode.ExtensionContext) {
    logger.info('CodeBoost extension activating');
    
    langserveManager = new LangserveManager(context);
    chatProvider = new ChatProvider(context, langserveManager);

    const openChatCommand = vscode.commands.registerCommand('codeboost.openChat', async () => {
        logger.debug('Open chat command executed');
        await chatProvider?.show();
    });

    const toggleChatCommand = vscode.commands.registerCommand('codeboost.toggleChat', () => {
        logger.debug('Toggle chat command executed');
        chatProvider?.toggle();
    });

    const provider = vscode.window.registerWebviewViewProvider('codeBoostChat', chatProvider);

    context.subscriptions.push(
        openChatCommand,
        toggleChatCommand,
        provider,
        logger // Add logger to dispose on deactivation
    );

    // The CodeBoost sidebar will be available in the activity bar

    langserveManager.start().catch(error => {
        logger.error('Failed to start language server', error instanceof Error ? error : new Error(String(error)));
        vscode.window.showErrorMessage('Failed to start CodeBoost Language Server');
    });

    // Show a welcome message with instructions to find the chat
    setTimeout(() => {
        vscode.window.showInformationMessage(
            'CodeBoost activated! Click the CodeBoost icon in the activity bar (left side) or use "Open CodeBoost Chat" from the command palette.',
            'Open Chat'
        ).then(selection => {
            if (selection === 'Open Chat') {
                chatProvider?.show();
            }
        });
    }, 1000);
    
    logger.info('CodeBoost extension activated successfully');
}

export async function deactivate() {
    logger.info('CodeBoost extension deactivating');
    
    if (langserveManager) {
        await langserveManager.stop();
    }
    
    logger.info('CodeBoost extension deactivated');
}