import { DatasetRow, BatchJob, ConversionResult, Config } from '../types/index.js';
import { AnthropicClient } from './anthropicClient.js';
import { DatasetReader } from './datasetReader.js';

export class BatchProcessor {
  private anthropicClient: AnthropicClient;
  private config: Config;
  private activeBatches: Map<string, BatchJob> = new Map();

  constructor(config: Config) {
    this.config = config;
    this.anthropicClient = new AnthropicClient(config);
  }

  async processBatches(dataset: DatasetRow[]): Promise<void> {
    const chunks = DatasetReader.chunkDataset(dataset, this.config.batchSize);

    console.log(`Submitting ${dataset.length} rows in ${chunks.length} batches (fire and forget)`);

    for (let i = 0; i < chunks.length; i++) {
      const chunk = chunks[i];
      this.processSingleBatch(chunk, `batch-${i}`).catch(error => {
        console.error(`Batch batch-${i} failed:`, error);
      });

      if (i < chunks.length - 1) {
        console.log(`Submitted batch ${i + 1}/${chunks.length}. Moving to next batch...`);
        await this.sleep(100);
      }
    }

    console.log(`All ${chunks.length} batches submitted successfully`);
  }

  private async processSingleBatch(rows: DatasetRow[], batchId: string): Promise<void> {
    const batchJob: BatchJob = {
      id: batchId,
      rows,
      status: 'pending',
      createdAt: new Date()
    };

    this.activeBatches.set(batchId, batchJob);

    try {
      console.log(`Starting batch ${batchId} with ${rows.length} rows`);
      
      batchJob.status = 'processing';
      const anthropicBatch = await this.anthropicClient.createBatch(rows);
      
      console.log(`Batch ${batchId} submitted to Anthropic. Batch ID: ${anthropicBatch.id}`);
      batchJob.status = 'submitted';
      
    } catch (error) {
      batchJob.status = 'failed';
      console.error(`Batch ${batchId} failed:`, error);
      throw error;
    }
  }



  private sleep(ms: number): Promise<void> {
    return new Promise(resolve => setTimeout(resolve, ms));
  }

  getActiveBatches(): BatchJob[] {
    return Array.from(this.activeBatches.values());
  }

  async processIndividually(dataset: DatasetRow[]): Promise<ConversionResult[]> {
    console.log(`Processing ${dataset.length} rows individually`);
    return await this.anthropicClient.processBatch(dataset);
  }
}