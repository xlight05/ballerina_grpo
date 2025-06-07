# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Development Commands

### Building and Compilation
```bash
npm run compile          # Compile TypeScript to JavaScript
npm run watch           # Watch mode for continuous compilation
npm run vscode:prepublish # Prepare for publishing (runs compile)
```

### Testing
```bash
npm test                # Run all unit tests (includes compile and lint)
npm run test:e2e        # Run end-to-end tests only
npm run pretest         # Run compile and lint (runs automatically before tests)
```

### Code Quality
```bash
npm run lint            # Run ESLint on TypeScript files
```

### Extension Development
- Press F5 in VS Code to launch Extension Development Host
- Use "Developer: Reload Window" in the Extension Development Host to reload changes
- Check "Output" panel → "CodeBoost Language Server" for server logs
- Use "Developer: Toggle Developer Tools" for webview debugging

## Architecture Overview

This is a VS Code extension that provides AI-powered Ballerina code generation using a **Language Server Protocol (LSP)** architecture. The codebase was recently migrated from an Express HTTP server to a proper LSP implementation.

### Core Architecture Components

**Extension Host (`src/extension.ts`)**
- Main VS Code extension entry point
- Manages extension activation, commands, and webview registration
- Coordinates between ChatProvider and LangserveManager

**Language Server Protocol Implementation**
- **LangserveManager** (`src/langserve/LangserveManager.ts`): LSP client that communicates with the language server
- **LanguageServer** (`src/langserve/LanguageServer.ts`): LSP server implementation that handles custom requests
- Uses IPC transport for client-server communication
- Custom LSP requests: `codeboost/generate` and `codeboost/chat`

**Chat Interface (`src/webview/ChatProvider.ts`)**
- Implements VS Code WebviewViewProvider
- Provides HTML/CSS/JavaScript chat interface in Explorer sidebar
- Handles streaming responses with real-time UI updates
- Supports code insertion directly into active editor

**Ollama Integration (`src/langserve/OllamaService.ts`)**
- Handles communication with local Ollama API (port 11434)
- Processes streaming NDJSON responses from Ollama
- Includes health checking and model management
- Specialized system prompts for Ballerina code generation

### Request Flow
1. User types message in webview chat interface
2. ChatProvider sends message to LangserveManager
3. LangserveManager sends LSP request to LanguageServer
4. LanguageServer calls OllamaService to generate code
5. Streaming response flows back through the chain
6. Webview displays real-time streaming code generation

### Key Implementation Details

**Language Server Communication**
- Uses `vscode-languageclient` and `vscode-languageserver` packages
- Custom request types defined as namespaces (GenerateRequest, ChatRequest)
- Server runs as separate Node.js process communicating via IPC
- Automatic restart and error handling for server lifecycle

**Testing Architecture**
- Comprehensive E2E tests with mocked Ollama responses using `nock`
- Tests cover extension activation, LSP communication, streaming, and error handling
- Language server tests verify actual LSP protocol communication
- Integration tests validate end-to-end workflow

**Webview Implementation**
- Self-contained HTML with embedded CSS and JavaScript
- Real-time streaming with chunked response handling
- Code syntax highlighting and insertion controls
- Collapsible interface with state persistence

## Development Notes

### Language Server Development
- Server code is in `src/langserve/LanguageServer.ts`
- Compiled output must be at `out/langserve/LanguageServer.js` for client to find it
- Server logs appear in VS Code Output panel under "CodeBoost Language Server"
- Server process lifecycle is managed by the LanguageClient

### Testing Considerations
- E2E tests actually start real language server instances
- Ollama API calls are mocked using `nock` in tests
- Some test "failures" indicate successful language server startup (tests expected it to fail)
- 404 errors in test output are expected when real Ollama instance isn't running

### Debugging
- Use VS Code debugger (F5) for extension development
- Language server runs in separate process - add console.log for debugging
- Webview debugging available through Developer Tools
- Network requests to Ollama visible in axios interceptors

### Dependencies
- Requires Node.js 16+ and VS Code 1.74.0+
- Local Ollama instance expected on http://localhost:11434
- Uses `codellama` model by default (configurable in OllamaService)
- Extension activates on VS Code startup (`onStartupFinished`)

## Extension Commands
- `codeboost.openChat`: Opens the chat interface
- `codeboost.toggleChat`: Toggles chat interface visibility
- Chat appears in Explorer sidebar as "CodeBoost Chat" webview