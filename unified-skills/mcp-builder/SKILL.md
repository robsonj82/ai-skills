---
name: mcp-builder
description: Guide for creating high-quality MCP (Model Context Protocol) servers. Includes architectural tables (transports, tool design, resources) and a phased development workflow (TypeScript/Python).
license: Complete terms in LICENSE.txt
---

# MCP Server Development Guide

## Overview

Create MCP (Model Context Protocol) servers that enable LLMs to interact with external services through well-designed tools.

---

## 1. MCP Architectural Core

### Transport Types

| Type | Use | Context |
|------|-----|---------|
| **Stdio** | Local, CLI-based | Default for local development |
| **SSE** | Web-based, streaming | Remote/Cloud servers |
| **WebSocket** | Real-time, bidirectional | Low-latency interactions |

### Tool Design Principles

| Principle | Description |
|-----------|-------------|
| **Clear name** | Action-oriented (get_weather, create_user) |
| **Single purpose** | One thing well |
| **Validated input** | Schema with types and descriptions |
| **Structured output** | Predictable response format |

### Resource Patterns

| Type | Use |
|------|-----|
| **Static** | Fixed data (config, docs) |
| **Dynamic** | Generated on request |
| **Template** | URI with parameters |

---

## 2. Development Workflow

Creating a high-quality MCP server involves four main phases:

### Phase 1: Planning

#### 1.1 Understand Modern MCP Design
- **API Coverage vs. Workflow Tools**: Prioritize comprehensive API coverage.
- **Discoverability**: Use consistent prefixes (e.g., `github_create_issue`).
- **Actionable Error Messages**: Guide agents toward solutions.

#### 1.2 Documentation
- **MCP Protocol**: `https://modelcontextprotocol.io/sitemap.xml`
- **TypeScript (Recommended)**: `typescript-sdk`
- **Python**: `python-sdk`

### Phase 2: Implementation

#### 2.1 Tool Implementation
- **Input Schema**: Use Zod (TypeScript) or Pydantic (Python).
- **Tool Description**: Concise summary of parameters and return types.
- **Annotations**: `readOnlyHint`, `destructiveHint`, `idempotentHint`.

### Phase 3: Review and Test
- **MCP Inspector**: `npx @modelcontextprotocol/inspector`
- **Code Quality**: No duplicated code, full type coverage.

### Phase 4: Create Evaluations
- Create 10 independent, read-only evaluation questions in XML format.

---

# Reference Files

- [📋 MCP Best Practices](./reference/mcp_best_practices.md)
- [⚡ TypeScript Implementation Guide](./reference/node_mcp_server.md)
- [🐍 Python Implementation Guide](./reference/python_mcp_server.md)
- [✅ Evaluation Guide](./reference/evaluation.md)
