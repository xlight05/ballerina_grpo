# CodeBoost Ballerina Assistant

AI-powered VSCode extension for generating Ballerina code from natural language queries.

## Features

- **Chat Interface**: Collapsible webview chat window for natural language code generation
- **Streaming Responses**: Real-time streaming of AI-generated code
- **Ollama Integration**: Uses local Ollama API for code generation
- **Langserve Architecture**: Clean separation of concerns with Express-based backend
- **Code Insertion**: Direct insertion of generated code into active editor
- **Ballerina Focused**: Specialized prompts for idiomatic Ballerina code

## Requirements

- Visual Studio Code ^1.74.0
- Node.js 16.x or higher
- Ollama running locally on port 11434
- A compatible code generation model (e.g., `codellama`, `deepseek-coder`)

## Installation

1. Clone this repository
2. Install dependencies:
   \`\`\`bash
   npm install
   \`\`\`
3. Compile the extension:
   \`\`\`bash
   npm run compile
   \`\`\`

## Setup

1. Install and start Ollama:
   \`\`\`bash
   # Install Ollama (macOS)
   brew install ollama
   
   # Start Ollama service
   ollama serve
   
   # Pull a code generation model
   ollama pull codellama
   \`\`\`

2. Configure the extension (optional):
   - The extension defaults to using `codellama` model on `http://localhost:11434`
   - You can modify these settings in the source code if needed

## Usage

1. Open the command palette (Cmd+Shift+P / Ctrl+Shift+P)
2. Run "Open CodeBoost Chat" or "Toggle CodeBoost Chat"
3. The chat panel will appear in the Explorer sidebar
4. Type your Ballerina code request in natural language
5. Watch as the AI generates code in real-time
6. Click "Insert" to add generated code to your active editor

### Example Queries

- "Create an HTTP service that returns Hello World"
- "Generate a REST API with CRUD operations for a User entity"
- "Write a function to parse JSON and return specific fields"
- "Create a client to consume a REST API with error handling"

## Development

### Running the Extension

1. Open this folder in VS Code
2. Press F5 or go to Run > Start Debugging
3. This opens a new Extension Development Host window
4. In the new window, the extension will be active

### Running Tests

\`\`\`bash
# Compile and run unit tests
npm test

# Run E2E tests (with mocked Ollama)
npm run test:e2e
\`\`\`

### Project Structure

\`\`\`
src/
├── extension.ts              # Main extension entry point
├── webview/
│   └── ChatProvider.ts      # Webview chat interface
├── langserve/
│   ├── LangserveManager.ts  # Express server manager
│   └── OllamaService.ts     # Ollama API client
└── test/
    ├── suite/               # Unit tests
    └── e2e/                 # End-to-end tests
\`\`\`

## Architecture

1. **Extension Host**: VSCode extension that manages the webview and commands
2. **Webview**: HTML/CSS/JS chat interface with streaming support
3. **Langserve Manager**: Express.js server handling HTTP endpoints
4. **Ollama Service**: Client for communicating with local Ollama instance
5. **Streaming Pipeline**: Real-time code generation with chunk-by-chunk delivery

## Testing

The extension includes comprehensive E2E tests that mock the Ollama API responses:

- Extension activation and command registration
- Webview chat functionality
- Streaming code generation
- Error handling and edge cases
- HTTP endpoint testing

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Ensure all tests pass: \`npm test && npm run test:e2e\`
6. Submit a pull request

## License

MIT License

## Troubleshooting

### Extension not starting
- Ensure Node.js 16+ is installed
- Run \`npm install\` to install dependencies
- Check the developer console for error messages

### Code generation not working
- Verify Ollama is running: \`curl http://localhost:11434/api/tags\`
- Ensure a compatible model is installed: \`ollama list\`
- Check the Output panel in VS Code for error messages

### Tests failing
- Ensure all dependencies are installed: \`npm install\`
- Compile the extension first: \`npm run compile\`
- For E2E tests, ensure no real Ollama server is interfering with mocks