import Anthropic from '@anthropic-ai/sdk';
import { DatasetRow, BallerinaSolution, ConversionResult, Config } from '../types/index.js';
import { SYSTEM_PROMPT, createUserPrompt } from './prompts.js';

export class AnthropicClient {
  private client: Anthropic;
  private config: Config;
  private systemPromptCacheId: string | null = null;
  private cacheCreatedAt: Date | null = null;

  constructor(config: Config) {
    this.client = new Anthropic({
      apiKey: config.anthropicApiKey,
    });
    this.config = config;
  }

  private async ensureSystemPromptCached(): Promise<string> {
    if (!this.systemPromptCacheId) {
      try {
        await this.client.messages.create({
          model: this.config.modelName,
          max_tokens: 1,
          messages: [{
            role: 'user',
            content: 'Cache this system prompt'
          }],
          system: [{
            type: 'text',
            text: SYSTEM_PROMPT,
            cache_control: { type: 'ephemeral', ttl: '1h' }
          }]
        });

        this.systemPromptCacheId = 'cached';
        console.log('System prompt cached successfully for 1 hour');
      } catch (error) {
        console.warn('Failed to cache system prompt:', error);
        this.systemPromptCacheId = null;
      }
    }

    return this.systemPromptCacheId || 'no-cache';
  }

  async convertSingle(row: DatasetRow): Promise<ConversionResult> {
    try {
      await this.ensureSystemPromptCached();
      console.log("Prompt: ", row.prompt);
      console.log("Tests: ", row.tests);

      const userPrompt = createUserPrompt(row.prompt, row.tests);
      
      const response = await this.client.messages.create({
        model: this.config.modelName,
        max_tokens: 4000,
        messages: [{
          role: 'user',
          content: userPrompt
        }],
        system: [{
          type: 'text',
          text: SYSTEM_PROMPT,
          cache_control: { type: 'ephemeral', ttl: '1h' }
        }]
      });

      const content = response.content[0];
      if (content.type !== 'text') {
        throw new Error('Unexpected response type from Claude');
      }

      const ballerinaCode = this.extractBallerinaSolution(content.text);

      return {
        original: row,
        ballerina: ballerinaCode,
        success: true
      };
    } catch (error) {
      return {
        original: row,
        ballerina: { code: '' },
        success: false,
        error: error instanceof Error ? error.message : 'Unknown error'
      };
    }
  }

  private extractBallerinaSolution(response: string): BallerinaSolution {
    const codeBlockMatch = response.match(/```ballerina\n([\s\S]*?)\n```/);
    
    if (codeBlockMatch) {
      return {
        code: codeBlockMatch[1].trim(),
        explanation: response.replace(codeBlockMatch[0], '').trim() || undefined
      };
    }

    return {
      code: response.trim(),
      explanation: undefined
    };
  }

  async createBatch(rows: DatasetRow[]): Promise<any> {
    // await this.ensureSystemPromptCached();

    const requests = rows.map((row, index) => ({
      custom_id: `request-${index}`,
      params: {
        model: this.config.modelName,
        max_tokens: 4000,
        system: [
          {
            type: "text" as const,
            text: SYSTEM_PROMPT,
            cache_control: { type: "ephemeral" as const, ttl: "1h" as const }
          }
        ],
        messages: [{
          role: 'user' as const,
          content: createUserPrompt(row.prompt, row.tests)
        }]
      }
    }));

    console.log(JSON.stringify(requests, null, 2));

    return await this.client.messages.batches.create({
      requests
    });
  }

  async getBatchStatus(batchId: string): Promise<any> {
    return await this.client.messages.batches.retrieve(batchId);
  }

  async getBatchResults(batchId: string, originalRows: DatasetRow[]): Promise<ConversionResult[]> {
    const batch = await this.getBatchStatus(batchId);
    
    if (batch.processing_status !== 'ended') {
      throw new Error(`Batch ${batchId} has not completed yet. Status: ${batch.processing_status}`);
    }

    if (!batch.results_url) {
      throw new Error(`Batch ${batchId} has no results URL`);
    }

    const response = await fetch(batch.results_url);
    const resultsText = await response.text();
    const results = resultsText.split('\n')
      .filter(line => line.trim())
      .map(line => JSON.parse(line));

    return results.map((result: any) => {
      const index = parseInt(result.custom_id.replace('request-', ''));
      const originalRow = originalRows[index];

      if (result.result && result.result.content && result.result.content[0]) {
        const ballerinaCode = this.extractBallerinaSolution(result.result.content[0].text);
        return {
          original: originalRow,
          ballerina: ballerinaCode,
          success: true
        };
      } else {
        return {
          original: originalRow,
          ballerina: { code: '' },
          success: false,
          error: result.error?.message || 'Unknown error from batch processing'
        };
      }
    });
  }

  async processBatch(rows: DatasetRow[]): Promise<ConversionResult[]> {
    const results: ConversionResult[] = [];
    
    for (const row of rows) {
      const result = await this.convertSingle(row);
      results.push(result);
      
      // Add a small delay to avoid rate limiting
      await new Promise(resolve => setTimeout(resolve, 100));
    }
    
    return results;
  }
}
