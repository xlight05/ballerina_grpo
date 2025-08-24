import { writeFile, mkdir } from 'fs/promises';
import { dirname } from 'path';
import { ConversionResult } from '../types/index.js';

export interface BalleriaDatasetRow {
  prompt: string;
  tests: string;
  ballerina_code: string;
  conversion_success: boolean;
  error?: string;
  explanation?: string;
}

export class DatasetWriter {
  private outputPath: string;

  constructor(outputPath: string) {
    this.outputPath = outputPath;
  }

  async writeResults(results: ConversionResult[]): Promise<void> {
    try {
      await mkdir(dirname(this.outputPath), { recursive: true });

      const ballerinaDataset: BalleriaDatasetRow[] = results.map(result => ({
        prompt: result.original.prompt,
        tests: result.original.tests,
        ballerina_code: result.ballerina.code,
        conversion_success: result.success,
        error: result.error,
        explanation: result.ballerina.explanation
      }));

      const jsonContent = JSON.stringify(ballerinaDataset, null, 2);
      await writeFile(this.outputPath, jsonContent, 'utf-8');

      console.log(`✓ Dataset written to ${this.outputPath}`);
      console.log(`  Total rows: ${results.length}`);
      console.log(`  Successful conversions: ${results.filter(r => r.success).length}`);
      console.log(`  Failed conversions: ${results.filter(r => !r.success).length}`);
    } catch (error) {
      throw new Error(`Failed to write dataset: ${error instanceof Error ? error.message : 'Unknown error'}`);
    }
  }

  async appendResults(results: ConversionResult[]): Promise<void> {
    const ballerinaDataset: BalleriaDatasetRow[] = results.map(result => ({
      prompt: result.original.prompt,
      tests: result.original.tests,
      ballerina_code: result.ballerina.code,
      conversion_success: result.success,
      error: result.error,
      explanation: result.ballerina.explanation
    }));

    try {
      let existingData: BalleriaDatasetRow[] = [];
      try {
        const existingContent = await import('fs').then(fs => 
          fs.promises.readFile(this.outputPath, 'utf-8')
        );
        existingData = JSON.parse(existingContent);
      } catch {
      }

      const combinedData = [...existingData, ...ballerinaDataset];
      const jsonContent = JSON.stringify(combinedData, null, 2);
      
      await mkdir(dirname(this.outputPath), { recursive: true });
      await writeFile(this.outputPath, jsonContent, 'utf-8');

      console.log(`✓ Results appended to ${this.outputPath}`);
      console.log(`  Added rows: ${results.length}`);
      console.log(`  Total rows: ${combinedData.length}`);
    } catch (error) {
      throw new Error(`Failed to append to dataset: ${error instanceof Error ? error.message : 'Unknown error'}`);
    }
  }

  static generateReport(results: ConversionResult[]): string {
    const total = results.length;
    const successful = results.filter(r => r.success).length;
    const failed = results.filter(r => !r.success).length;
    const successRate = ((successful / total) * 100).toFixed(2);

    const errorCounts = new Map<string, number>();
    results.filter(r => !r.success && r.error).forEach(r => {
      const error = r.error!;
      errorCounts.set(error, (errorCounts.get(error) || 0) + 1);
    });

    let report = `\n📊 Conversion Report\n`;
    report += `==================\n`;
    report += `Total rows processed: ${total}\n`;
    report += `Successful conversions: ${successful}\n`;
    report += `Failed conversions: ${failed}\n`;
    report += `Success rate: ${successRate}%\n`;

    if (errorCounts.size > 0) {
      report += `\n❌ Error Summary:\n`;
      Array.from(errorCounts.entries())
        .sort((a, b) => b[1] - a[1])
        .forEach(([error, count]) => {
          report += `  • ${error}: ${count} occurrences\n`;
        });
    }

    return report;
  }
}