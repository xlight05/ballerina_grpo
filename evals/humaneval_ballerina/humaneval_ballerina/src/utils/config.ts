import { Config } from '../types/index.js';
import dotenv from 'dotenv';

dotenv.config();

export function loadConfig(): Config {
  const anthropicApiKey = process.env.ANTHROPIC_API_KEY;
  if (!anthropicApiKey) {
    throw new Error('ANTHROPIC_API_KEY environment variable is required');
  }

  return {
    anthropicApiKey,
    inputDatasetPath: process.env.INPUT_DATASET_PATH || './humaneval_extracted.json',
    outputDatasetPath: process.env.OUTPUT_DATASET_PATH || './data/ballerina_dataset.json',
    batchSize: parseInt(process.env.BATCH_SIZE || '50'),
    modelName: process.env.MODEL_NAME || 'claude-3-5-sonnet-20241022'
  };
}

export function validateConfig(config: Config): void {
  if (!config.anthropicApiKey.trim()) {
    throw new Error('Anthropic API key cannot be empty');
  }

  if (config.batchSize <= 0 || config.batchSize > 1000) {
    throw new Error('Batch size must be between 1 and 1000');
  }
}