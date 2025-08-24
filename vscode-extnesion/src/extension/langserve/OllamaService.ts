import axios from 'axios';

interface OllamaResponse {
    model: string;
    created_at?: string;
    response: string;
    done: boolean;
    context?: number[];
}

export class OllamaService {
    private baseUrl: string;
    private model: string;

    constructor(baseUrl: string = 'http://localhost:11434', model: string = 'hf.co/xlight05/base_test_4_grpo_gguf:latest') {
        this.baseUrl = baseUrl;
        this.model = model;
    }

    public async generateCode(
        prompt: string, 
        onChunk?: (chunk: string) => void
    ): Promise<string> {
        try {
            const response = await axios.post(`${this.baseUrl}/api/generate`, {
                model: this.model,
                prompt: `${prompt}`,
                stream: true,
            }, {
                responseType: 'stream',
                timeout: 60000
            });

            return new Promise((resolve, reject) => {
                let fullResponse = '';
                let buffer = '';

                response.data.on('data', (chunk: Buffer) => {
                    buffer += chunk.toString();
                    
                    const lines = buffer.split('\n');
                    buffer = lines.pop() || '';

                    for (const line of lines) {
                        if (line.trim()) {
                            try {
                                const data: OllamaResponse = JSON.parse(line);
                                if (data.response) {
                                    fullResponse += data.response;
                                    onChunk?.(data.response);
                                }
                                if (data.done) {
                                    resolve(fullResponse);
                                    return;
                                }
                            } catch (parseError) {
                                console.warn('Failed to parse Ollama response line:', line);
                            }
                        }
                    }
                });

                response.data.on('end', () => {
                    resolve(fullResponse);
                });

                response.data.on('error', (error: Error) => {
                    reject(new Error(`Ollama stream error: ${error.message}`));
                });
            });

        } catch (error) {
            if (axios.isAxiosError(error)) {
                if (error.code === 'ECONNREFUSED') {
                    throw new Error('Ollama service is not running. Please start Ollama first.');
                }
                throw new Error(`Ollama API error: ${error.message}`);
            }
            throw error;
        }
    }

    public async checkHealth(): Promise<boolean> {
        try {
            const response = await axios.get(`${this.baseUrl}/api/tags`, {
                timeout: 5000
            });
            return response.status === 200;
        } catch (error) {
            return false;
        }
    }

    public async listModels(): Promise<string[]> {
        try {
            const response = await axios.get(`${this.baseUrl}/api/tags`);
            return response.data.models?.map((model: any) => model.name) || [];
        } catch (error) {
            console.error('Failed to list Ollama models:', error);
            return [];
        }
    }

    public setModel(model: string): void {
        this.model = model;
    }

    public getModel(): string {
        return this.model;
    }

    public setBaseUrl(url: string): void {
        this.baseUrl = url;
    }

    public getBaseUrl(): string {
        return this.baseUrl;
    }
}
