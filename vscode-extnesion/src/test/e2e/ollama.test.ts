import * as assert from 'assert';
import * as stream from 'stream';
import nock from 'nock';
import { OllamaService } from '../../extension/langserve/OllamaService';

suite('Ollama Service E2E Tests', () => {
    let ollamaService: OllamaService;
    const mockOllamaUrl = 'http://localhost:11434';

    setup(() => {
        ollamaService = new OllamaService(mockOllamaUrl, 'test-model');
        nock.cleanAll();
    });

    teardown(() => {
        nock.cleanAll();
    });

    test('Should handle streaming response from Ollama', async () => {
        const responses = [
            { model: "test-model", response: "import", done: false },
            { model: "test-model", response: " ballerina/http;\n\n", done: false },
            { model: "test-model", response: "service / on new http:Listener(8080) {\n", done: false },
            { model: "test-model", response: "    resource function get hello() returns string {\n", done: false },
            { model: "test-model", response: "        return \"Hello World!\";\n    }\n}", done: false },
            { model: "test-model", response: "", done: true }
        ];

        const mockResponseData = responses.map(r => JSON.stringify(r)).join('\n');

        const readable = new stream.Readable({
            read() {
                this.push(mockResponseData);
                this.push(null);
            }
        });

        nock(mockOllamaUrl)
            .post('/api/generate')
            .reply(200, () => readable);

        const chunks: string[] = [];
        const result = await ollamaService.generateCode(
            'Create a simple HTTP service that returns Hello World',
            (chunk: string) => {
                chunks.push(chunk);
            }
        );

        assert.ok(result.length > 0);
        assert.ok(result.includes('import ballerina/http'));
        assert.ok(result.includes('Hello World'));
        assert.ok(chunks.length > 0);
        
        const fullChunks = chunks.join('');
        assert.strictEqual(fullChunks, result);
    });

    test('Should handle connection errors gracefully', async () => {
        nock(mockOllamaUrl)
            .post('/api/generate')
            .replyWithError({ code: 'ECONNREFUSED' });

        await assert.rejects(
            async () => {
                await ollamaService.generateCode('test prompt');
            },
            (error: Error) => {
                return error.message.includes('Ollama service is not running');
            }
        );
    });

    test('Should check health endpoint', async () => {
        nock(mockOllamaUrl)
            .get('/api/tags')
            .reply(200, { models: [] });

        const isHealthy = await ollamaService.checkHealth();
        assert.strictEqual(isHealthy, true);
    });

    test('Should handle health check failure', async () => {
        nock(mockOllamaUrl)
            .get('/api/tags')
            .reply(500);

        const isHealthy = await ollamaService.checkHealth();
        assert.strictEqual(isHealthy, false);
    });

    test('Should list available models', async () => {
        const mockModels = {
            models: [
                { name: 'codellama:latest' },
                { name: 'llama2:latest' }
            ]
        };

        nock(mockOllamaUrl)
            .get('/api/tags')
            .reply(200, mockModels);

        const models = await ollamaService.listModels();
        assert.deepStrictEqual(models, ['codellama:latest', 'llama2:latest']);
    });

    test('Should handle empty model list', async () => {
        nock(mockOllamaUrl)
            .get('/api/tags')
            .reply(200, {});

        const models = await ollamaService.listModels();
        assert.deepStrictEqual(models, []);
    });

    test('Should handle model configuration', () => {
        const newModel = 'new-test-model';
        ollamaService.setModel(newModel);
        assert.strictEqual(ollamaService.getModel(), newModel);
    });

    test('Should handle base URL configuration', () => {
        const newUrl = 'http://localhost:11435';
        ollamaService.setBaseUrl(newUrl);
        assert.strictEqual(ollamaService.getBaseUrl(), newUrl);
    });
});