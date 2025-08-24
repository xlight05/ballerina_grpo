#!/usr/bin/env node

import { loadConfig, validateConfig } from './utils/config.js';
import { DatasetReader } from './services/datasetReader.js';
import { BatchProcessor } from './services/batchProcessor.js';

async function main() {
  try {
    console.log('🚀 Starting TypeScript to Ballerina Dataset Conversion');
    
    const config = loadConfig();
    validateConfig(config);
    
    console.log(`📋 Configuration:
  • Input: ${config.inputDatasetPath}
  • Output: ${config.outputDatasetPath}  
  • Model: ${config.modelName}
  • Batch Size: ${config.batchSize}
  • Prompt Cache: 1 hour TTL`);

    const reader = new DatasetReader(config.inputDatasetPath);
    console.log('\n📖 Reading input dataset...');
    const dataset = await reader.readDataset();
    console.log(`✓ Loaded ${dataset.length} rows from dataset`);

    const processor = new BatchProcessor(config);
    console.log('\n🔄 Starting batch processing...');
    
    const useBatches = dataset.length >= 10;
    
    // if (useBatches) {
      console.log('Using Anthropic Batches API for processing (fire and forget)');
      await processor.processBatches(dataset);
    // } else {
    //   console.log('Using individual API calls for processing (dataset too small for batches)');
    //   results = await processor.processIndividually(dataset);
    // }

    console.log('\n🎉 All batches submitted successfully! Process will continue in background.');

  } catch (error) {
    console.error('\n❌ Error during conversion:');
    console.error(error instanceof Error ? error.message : 'Unknown error');
    process.exit(1);
  }
}

if (import.meta.url === `file://${process.argv[1]}`) {
  main().catch(error => {
    console.error('Fatal error:', error);
    process.exit(1);
  });
}
