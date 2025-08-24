export interface DatasetRow {
  prompt: string;
  tests: string;
}

export interface BallerinaSolution {
  code: string;
  explanation?: string;
}

export interface ConversionResult {
  original: DatasetRow;
  ballerina: BallerinaSolution;
  success: boolean;
  error?: string;
}

export interface BatchJob {
  id: string;
  rows: DatasetRow[];
  status: 'pending' | 'processing' | 'submitted' | 'completed' | 'failed';
  results?: ConversionResult[];
  createdAt: Date;
  completedAt?: Date;
}

export interface Config {
  anthropicApiKey: string;
  inputDatasetPath: string;
  outputDatasetPath: string;
  batchSize: number;
  modelName: string;
}