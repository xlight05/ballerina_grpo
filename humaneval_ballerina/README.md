# TypeScript to Ballerina Dataset Converter

Convert TypeScript programming problems and solutions to equivalent Ballerina code using Anthropic Claude Sonnet 4.

## Features

- 🤖 **Claude Sonnet 4 Integration**: Uses the latest Claude model for high-quality conversions
- ⚡ **Batch Processing**: Efficient processing using Anthropic's Batches API
- 🗂️ **Prompt Caching**: 1-hour system prompt caching for cost efficiency
- 📊 **Progress Tracking**: Real-time processing status and detailed reports
- 🔧 **Flexible Configuration**: Environment-based configuration
- 📝 **Detailed Logging**: Comprehensive conversion reports and error tracking

## Quick Start

### 1. Installation

```bash
npm install
```

### 2. Configuration

Copy the example environment file and configure your settings:

```bash
cp .env.example .env
```

Edit `.env` with your configuration:

```env
ANTHROPIC_API_KEY=your_anthropic_api_key_here
INPUT_DATASET_PATH=./data/input_dataset.json
OUTPUT_DATASET_PATH=./data/ballerina_dataset.json
```

### 3. Prepare Input Dataset

Create your input dataset file with the following JSON structure:

```json
[
  {
    "prompt": "Write a function that takes two numbers and returns their sum",
    "test": "assert(add(2, 3) === 5)"
  },
  {
    "prompt": "Create a function to check if a number is even",
    "test": "assert(isEven(4) === true && isEven(3) === false)"
  }
]
```

### 4. Run Conversion

```bash
# Development mode
npm run dev

# Build and run
npm run build
npm start
```

## Configuration Options

| Environment Variable | Default | Description |
|---------------------|---------|-------------|
| `ANTHROPIC_API_KEY` | *required* | Your Anthropic API key |
| `INPUT_DATASET_PATH` | `./data/input_dataset.json` | Path to input TypeScript dataset |
| `OUTPUT_DATASET_PATH` | `./data/ballerina_dataset.json` | Path for output Ballerina dataset |
| `BATCH_SIZE` | `50` | Number of items per batch (1-1000) |
| `MAX_CONCURRENT_BATCHES` | `3` | Maximum concurrent batch processing (1-10) |
| `MODEL_NAME` | `claude-3-5-sonnet-20241022` | Claude model to use |
| `PROMPT_CACHE_TTL_HOURS` | `1` | System prompt cache duration (1-24 hours) |

## Output Format

The generated Ballerina dataset includes:

```json
[
  {
    "prompt": "Original problem description",
    "test": "Original test case", 
    "ballerina_code": "Generated Ballerina solution",
    "conversion_success": true,
    "explanation": "Optional explanation of the conversion"
  }
]
```

## Processing Modes

- **Batch Processing**: Used for datasets with 10+ items. Utilizes Anthropic's Batches API for efficient processing
- **Individual Processing**: Used for smaller datasets. Processes items one by one with rate limiting

## Error Handling

The application provides comprehensive error handling:
- Network connectivity issues
- API rate limiting
- Malformed input data
- Invalid Ballerina code generation
- Detailed error reporting in output dataset

## Performance Optimization

- **Prompt Caching**: System prompts are cached for 1 hour to reduce token usage
- **Concurrent Batching**: Multiple batches processed simultaneously
- **Intelligent Fallback**: Automatically switches between batch and individual processing

## Development

```bash
# Install dependencies
npm install

# Run in development mode
npm run dev

# Build TypeScript
npm run build

# Clean build directory
npm run clean
```

## Requirements

- Node.js 18+
- Anthropic API key
- Valid TypeScript dataset in JSON format

## License

MIT