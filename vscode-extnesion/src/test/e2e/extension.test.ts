import * as assert from 'assert';
import * as vscode from 'vscode';
import { LangserveManager } from '../../extension/langserve/LangserveManager';
import { OllamaService } from '../../extension/langserve/OllamaService';

suite('CodeBoost Extension E2E Tests', () => {
    let langserveManager: LangserveManager;

    suiteSetup(async () => {
        // Mock extension context for testing
        const mockContext = {
            asAbsolutePath: (path: string) => path,
            extensionUri: vscode.Uri.file(__dirname)
        } as vscode.ExtensionContext;
        langserveManager = new LangserveManager(mockContext);
        await langserveManager.start();
    });

    suiteTeardown(() => {
        langserveManager.stop();
    });

    test('Extension should be present', () => {
        const extension = vscode.extensions.getExtension('codeboost.codeboost-ballerina');
        assert.ok(extension);
    });

    test('Extension should activate', async () => {
        const extension = vscode.extensions.getExtension('codeboost.codeboost-ballerina');
        assert.ok(extension);
        
        if (!extension.isActive) {
            await extension.activate();
        }
        
        assert.ok(extension.isActive);
    });

    test('Commands should be registered', async () => {
        const commands = await vscode.commands.getCommands();
        assert.ok(commands.includes('codeboost.openChat'));
        assert.ok(commands.includes('codeboost.toggleChat'));
    });

    test('Chat command should execute without error', async () => {
        await assert.doesNotReject(async () => {
            await vscode.commands.executeCommand('codeboost.openChat');
        });
    });

    test('Toggle chat command should execute without error', async () => {
        await assert.doesNotReject(async () => {
            await vscode.commands.executeCommand('codeboost.toggleChat');
        });
    });

    test('Langserve manager should be running', () => {
        assert.ok(langserveManager.isRunning());
    });
});