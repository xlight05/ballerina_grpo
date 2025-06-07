import { readFile } from 'fs/promises';
import { DatasetRow } from '../types/index.js';

export class DatasetReader {
  private filePath: string;

  constructor(filePath: string) {
    this.filePath = filePath;
  }

  async readDataset(): Promise<DatasetRow[]> {
    try {
      const fileContent = await readFile(this.filePath, 'utf-8');
      const data = JSON.parse(fileContent);
      
      if (!Array.isArray(data)) {
        throw new Error('Dataset must be an array');
      }

      return data.map((item: any, index: number) => {
        if (!item.prompt || !item.tests) {
          throw new Error(`Invalid dataset row at index ${index}: missing 'prompt' or 'tests' field`);
        }
        
        return {
          prompt: item.prompt,
          tests: item.tests
        };
      });
    } catch (error) {
      if (error instanceof SyntaxError) {
        throw new Error(`Invalid JSON in dataset file: ${error.message}`);
      }
      throw error;
    }
  }

  async *readDatasetStream(): AsyncGenerator<DatasetRow, void, unknown> {
    const dataset = await this.readDataset();
    for (const row of dataset) {
      yield row;
    }
  }

  static chunkDataset(dataset: DatasetRow[], chunkSize: number): DatasetRow[][] {
    const chunks: DatasetRow[][] = [];
    for (let i = 0; i < dataset.length; i += chunkSize) {
      chunks.push(dataset.slice(i, i + chunkSize));
    }
    return chunks;
  }
}