import * as vscode from 'vscode';
import {
    LanguageClient,
    LanguageClientOptions,
    ServerOptions,
    TransportKind,
    RequestType,
    NotificationType
} from 'vscode-languageclient/node';
import { OllamaService } from './OllamaService';
import { logger } from '../utils/logger';
import { 
    StreamChunkNotification, 
    StreamCompleteNotification, 
    StreamErrorNotification 
} from '../../shared/types/messages';

interface GenerateRequest {
    message: string;
    requestId?: string;
}

interface ChatRequest {
    message: string;
    history?: any[];
    requestId?: string;
}

namespace GenerateRequest {
    export const type = new RequestType<GenerateRequest, string, void>('codeboost/generate');
}

namespace ChatRequest {
    export const type = new RequestType<ChatRequest, string, void>('codeboost/chat');
}

// Streaming notification types
namespace StreamChunk {
    export const type = new NotificationType<StreamChunkNotification>('codeboost/streamChunk');
}

namespace StreamComplete {
    export const type = new NotificationType<StreamCompleteNotification>('codeboost/streamComplete');
}

namespace StreamError {
    export const type = new NotificationType<StreamErrorNotification>('codeboost/streamError');
}

export class LangserveManager {
    private client: LanguageClient | undefined;
    private ollamaService: OllamaService;
    private context: vscode.ExtensionContext;
    private activeStreams: Map<string, (chunk: string) => void> = new Map();

    constructor(context: vscode.ExtensionContext) {
        this.context = context;
        this.ollamaService = new OllamaService();
        logger.info('LangserveManager initialized');
    }

    public async start(): Promise<void> {
        const serverModule = this.context.asAbsolutePath('out/extension/langserve/LanguageServer.js');
        logger.info('Starting language server', { serverModule });
        
        const serverOptions: ServerOptions = {
            run: { module: serverModule, transport: TransportKind.ipc },
            debug: { module: serverModule, transport: TransportKind.ipc }
        };

        const clientOptions: LanguageClientOptions = {
            documentSelector: [{ scheme: 'file', language: 'ballerina' }],
            synchronize: {
                fileEvents: vscode.workspace.createFileSystemWatcher('**/*.bal')
            }
        };

        this.client = new LanguageClient(
            'codeBoostLanguageServer',
            'CodeBoost Language Server',
            serverOptions,
            clientOptions
        );

        await this.client.start();
        
        // Set up streaming notification handlers
        this.setupStreamingHandlers();
        
        logger.info('CodeBoost Language Server started successfully');
    }

    private setupStreamingHandlers(): void {
        if (!this.client) {
            return;
        }

        // Handle streaming chunks
        this.client.onNotification(StreamChunk.type, (notification: StreamChunkNotification) => {
            const handler = this.activeStreams.get(notification.requestId);
            if (handler) {
                logger.debug('Received stream chunk', { requestId: notification.requestId, chunkLength: notification.chunk.length });
                handler(notification.chunk);
            }
        });

        // Handle stream completion
        this.client.onNotification(StreamComplete.type, (notification: StreamCompleteNotification) => {
            const handler = this.activeStreams.get(notification.requestId);
            if (handler) {
                logger.debug('Stream completed', { requestId: notification.requestId, responseLength: notification.finalResponse.length });
                // Clean up the handler
                this.activeStreams.delete(notification.requestId);
            }
        });

        // Handle stream errors
        this.client.onNotification(StreamError.type, (notification: StreamErrorNotification) => {
            const handler = this.activeStreams.get(notification.requestId);
            if (handler) {
                logger.error('Stream error received', new Error(notification.error), { requestId: notification.requestId });
                // Clean up the handler
                this.activeStreams.delete(notification.requestId);
            }
        });
    }

    public async stop(): Promise<void> {
        if (this.client) {
            try {
                logger.info('Stopping language server');
                await this.client.stop();
                logger.info('Language server stopped successfully');
            } catch (error) {
                logger.error('Error stopping language server', error instanceof Error ? error : new Error(String(error)));
            } finally {
                this.client = undefined;
            }
        }
    }

    public async streamCodeGeneration(
        message: string, 
        onChunk: (chunk: string) => void
    ): Promise<string> {
        if (!this.client) {
            throw new Error('Language server not started');
        }

        const requestId = this.generateRequestId();
        
        try {
            logger.debug('Sending streaming code generation request', { messageLength: message.length, requestId });
            
            // Register the chunk handler
            this.activeStreams.set(requestId, onChunk);
            
            // Send the request with requestId
            const result = await this.client.sendRequest(GenerateRequest.type, { message, requestId });
            
            logger.debug('Code generation completed', { responseLength: result.length, requestId });
            return result;
        } catch (error) {
            // Clean up the handler on error
            this.activeStreams.delete(requestId);
            logger.error('Code generation error', error instanceof Error ? error : new Error(String(error)), { requestId });
            throw error;
        }
    }

    public async generateCode(message: string): Promise<string> {
        if (!this.client) {
            throw new Error('Language server not started');
        }

        try {
            return await this.client.sendRequest(GenerateRequest.type, { message });
        } catch (error) {
            console.error('Code generation error:', error);
            throw error;
        }
    }

    public async chat(message: string, history?: any[]): Promise<string> {
        if (!this.client) {
            throw new Error('Language server not started');
        }

        try {
            return await this.client.sendRequest(ChatRequest.type, { message, history });
        } catch (error) {
            console.error('Chat error:', error);
            throw error;
        }
    }

    public isRunning(): boolean {
        return this.client !== undefined && this.client.isRunning();
    }

    private generateRequestId(): string {
        return `req_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`;
    }
}