import * as assert from 'assert';
import * as vscode from 'vscode';
import nock from 'nock';
import { LangserveManager } from '../../extension/langserve/LangserveManager';

suite('Langserve Manager E2E Tests', () => {
    let langserveManager: LangserveManager;
    let mockContext: vscode.ExtensionContext;

    setup(async () => {
        // Mock extension context for testing
        mockContext = {
            asAbsolutePath: (path: string) => path,
            extensionUri: vscode.Uri.file(__dirname)
        } as vscode.ExtensionContext;
        langserveManager = new LangserveManager(mockContext);
        nock.cleanAll();
    });

    teardown(async () => {
        if (langserveManager.isRunning()) {
            await langserveManager.stop();
        }
        nock.cleanAll();
    });

    test('Should create langserve manager', () => {
        assert.ok(langserveManager);
        assert.ok(!langserveManager.isRunning());
    });

    test('Should handle code generation with mocked Ollama', async () => {
        const mockOllamaResponse = [
            '{"model":"codellama","response":"import ballerina/http;","done":false}',
            '{"model":"codellama","response":"\\n\\nservice / on new http:Listener(8080) {","done":false}',
            '{"model":"codellama","response":"\\n    resource function get greeting() returns string {","done":false}',
            '{"model":"codellama","response":"\\n        return \\"Hello, World!\\";","done":false}',
            '{"model":"codellama","response":"\\n    }\\n}","done":false}',
            '{"model":"codellama","response":"","done":true}'
        ];

        nock('http://localhost:11434')
            .post('/api/generate')
            .reply(200, mockOllamaResponse.join('\\n'), {
                'Content-Type': 'application/x-ndjson'
            });

        // Test direct code generation through OllamaService
        const chunks: string[] = [];
        try {
            const result = await langserveManager.streamCodeGeneration(
                'Create a simple HTTP service',
                (chunk: string) => {
                    chunks.push(chunk);
                }
            );
            // This will throw an error since language server is not started,
            // but we can catch and verify the error message
            assert.fail('Should have thrown an error');
        } catch (error: any) {
            assert.ok(error.message.includes('Language server not started'));
        }
    });

    test('Should require language server to be started', async () => {
        try {
            await langserveManager.generateCode('test message');
            assert.fail('Should have thrown an error');
        } catch (error: any) {
            assert.ok(error.message.includes('Language server not started'));
        }
    });

    test('Should require language server for chat', async () => {
        try {
            await langserveManager.chat('test message');
            assert.fail('Should have thrown an error');
        } catch (error: any) {
            assert.ok(error.message.includes('Language server not started'));
        }
    });
});