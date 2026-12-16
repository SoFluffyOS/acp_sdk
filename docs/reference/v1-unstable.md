---
order: 3
---

# ACP V1 Unstable Reference

Generated from `agentclientprotocol/agent-client-protocol` release `schema-v1.39.0` (unstable channel, wire protocol `v1`).

```dart
import 'package:acp_sdk/v1_unstable.dart';
```

## Track Metadata

- **Track ID:** `v1_unstable`
- **Upstream tag:** `schema-v1.39.0`
- **Protocol version:** `1`
- **Schema definitions:** `286`
- **RPC methods:** `42`

## Agent Methods (`AcpAgentClient` / `AcpAgentHandler`)

| Constant Key | Wire Method |
| :--- | :--- |
| `initialize` | `initialize` |
| `authenticate` | `authenticate` |
| `providers_list` | `providers/list` |
| `providers_set` | `providers/set` |
| `providers_disable` | `providers/disable` |
| `session_new` | `session/new` |
| `session_load` | `session/load` |
| `session_set_mode` | `session/set_mode` |
| `session_set_config_option` | `session/set_config_option` |
| `session_prompt` | `session/prompt` |
| `session_cancel` | `session/cancel` |
| `mcp_message` | `mcp/message` |
| `session_list` | `session/list` |
| `session_delete` | `session/delete` |
| `session_fork` | `session/fork` |
| `session_archive` | `session/archive` |
| `session_unarchive` | `session/unarchive` |
| `session_status` | `session/status` |
| `session_options` | `session/options` |
| `session_set_title` | `session/set_title` |
| `session_resume` | `session/resume` |
| `session_close` | `session/close` |
| `logout` | `logout` |
| `auth_status` | `auth/status` |
| `quota_status` | `quota/status` |

## Client Methods (`AcpClientPeer` / `AcpClientHandler`)

| Constant Key | Wire Method |
| :--- | :--- |
| `session_request_permission` | `session/request_permission` |
| `session_update` | `session/update` |
| `fs_write_text_file` | `fs/write_text_file` |
| `fs_read_text_file` | `fs/read_text_file` |
| `terminal_create` | `terminal/create` |
| `terminal_output` | `terminal/output` |
| `terminal_release` | `terminal/release` |
| `terminal_wait_for_exit` | `terminal/wait_for_exit` |
| `terminal_kill` | `terminal/kill` |
| `mcp_message` | `mcp/message` |
| `elicitation_create` | `elicitation/create` |
| `elicitation_complete` | `elicitation/complete` |
| `auth_status_update` | `auth/status_update` |
| `quota_status_update` | `quota/status_update` |

## Proxy Methods (`AcpProxyClient` / `AcpProxyHandler`)

| Constant Key | Wire Method |
| :--- | :--- |
| `proxy_initialize` | `proxy/initialize` |
| `proxy_successor` | `proxy/successor` |

## Protocol Methods (`AcpProtocolMethods`)

| Constant Key | Wire Method |
| :--- | :--- |
| `cancel_request` | `$/cancel_request` |

## Extensible Enums (21)

Generated as zero-cost Dart `extension type const` wrappers. Unknown wire values are accepted and round-tripped losslessly.

| Type | Known Wire Values | Summary |
| :--- | :--- | :--- |
| `AuthState` | `authenticated`, `unauthenticated`, `not_required`, `unknown` | The Agent's authentication state. |
| `CompactionStatus` | `in_progress`, `completed`, `failed`, `cancelled` | Lifecycle state of a context compaction. |
| `CursorAnchorPosition` | `before`, `after` | **UNSTABLE** |
| `ElicitationSchemaType` | `object` | Type discriminator for elicitation schemas. |
| `ErrorCode` | `-32700`, `-32600`, `-32601`, `-32602`, `-32603`, `-32800`, `-32000`, `-32002`, … (10 total) | Predefined error codes for common JSON-RPC and ACP-specific errors. |
| `LlmProtocol` | `anthropic`, `openai`, `azure`, `vertex`, `bedrock` | **UNSTABLE** |
| `NoticeSeverity` | `info`, `warning`, `error` | Severity hint for a session notice. |
| `PermissionOptionKind` | `allow_once`, `allow_always`, `reject_once`, `reject_always` | The type of permission option being presented to the user. |
| `PlanEntryPriority` | `high`, `medium`, `low` | Priority levels for plan entries. |
| `PlanEntryStatus` | `pending`, `in_progress`, `completed` | Status of a plan entry in the execution flow. |
| `QuotaMeterStatus` | `ok`, `warning`, `exceeded` | **UNSTABLE** |
| `QuotaPoolState` | `available`, `exhausted`, `unavailable` | **UNSTABLE** |
| `Role` | `assistant`, `user` | The sender or recipient of messages and data in a conversation. |
| `SessionArchiveFilter` | `exclude`, `include`, `only` | **UNSTABLE** |
| `SessionConfigOptionCategory` | `mode`, `model`, `model_config`, `speed`, `thought_level` | Semantic category for a session configuration option. |
| `SessionStatus` | `open`, `saved` | **UNSTABLE** |
| `StopReason` | `end_turn`, `max_tokens`, `max_turn_requests`, `refusal`, `cancelled` | Reasons why an agent stops processing a prompt turn. |
| `StringFormat` | `email`, `uri`, `date`, `date-time` | String format types for string properties in elicitation schemas. |
| `SystemPromptMode` | `append`, `override` | How the Agent combines a client-provided system prompt with its own instructions. |
| `ToolCallStatus` | `pending`, `in_progress`, `completed`, `failed` | Execution status of a tool call. |
| `ToolKind` | `read`, `edit`, `delete`, `move`, `search`, `execute`, `think`, `fetch`, … (10 total) | Categories of tools that can be invoked. |

## Sealed Unions (28)

Generated as Dart 3 `sealed class` hierarchies with a forward-compatible `*Unknown` fallback variant for unrecognized wire shapes.

| Type | Variants | Summary |
| :--- | :---: | :--- |
| `AgentResponse` | 2 | A JSON-RPC response object. |
| `AuthMethod` | 2 | Describes an available authentication method. |
| `AvailableCommandInput` | 1 | The input specification for a command. |
| `ClientResponse` | 2 | A JSON-RPC response object. |
| `ContentBlock` | 5 | Content blocks represent displayable information in the Agent Client Protocol. |
| `CreateElicitationRequest` | 3 | Request from the agent to elicit structured user input. |
| `CreateElicitationResponse` | 4 | Response from the client to an elicitation request. |
| `CursorAnchor` | 7 | **UNSTABLE** |
| `ElicitationContentValue` | 5 | Allowed wire representations for `ElicitationContentValue`. |
| `ElicitationFormMode` | 2 | Form-based elicitation mode where the client renders a form from the provided schema. |
| `ElicitationPropertySchema` | 6 | Property schema for elicitation form fields. |
| `ElicitationUrlMode` | 2 | URL-based elicitation mode where the client directs the user to a URL. |
| `EmbeddedResourceResource` | 2 | Resource content that can be embedded in a message. |
| `IdleStateUpdate` | 8 | Foreground work is not in progress. The parent can give the child more work. |
| `InitialSessionConfigOption` | 2 | An initial value for a config option, sent in `configOptions` on a session setup request. |
| `McpServer` | 4 | Configuration for connecting to an MCP (Model Context Protocol) server. |
| `MessageMcpResponse` | 2 | **UNSTABLE** |
| `MultiSelectItems` | 3 | Items for a multi-select (array) property schema. |
| `PlanUpdateContent` | 2 | Updated content for a plan. |
| `ProxyResponse` | 2 | A JSON-RPC response object. |
| `RequestId` | 3 | JSON RPC Request Id |
| `RequestPermissionOutcome` | 2 | The outcome of a permission request. |
| `SessionConfigOption` | 2 | A session configuration option selector and its current state. |
| `SessionConfigSelectOptions` | 2 | Possible values for a session configuration option. |
| `SessionUpdate` | 22 | Different types of updates that can be sent during session processing. |
| `SetSessionConfigOptionRequest` | 2 | Request parameters for setting a session configuration option. |
| `StateUpdate` | 5 | Current foreground-work state of a reusable child session. |
| `ToolCallContent` | 4 | Content produced by a tool call. |

## Data Models (207)

Immutable Dart classes preserving unknown JSON fields in `extra` and honoring `x-deserialize-*` schema hints.

| Model | Required Fields | Total Fields | Summary |
| :--- | :---: | :---: | :--- |
| `AgentAuthCapabilities` | 0 | 3 | Authentication-related capabilities supported by the agent. |
| `AgentCapabilities` | 0 | 8 | Capabilities supported by the agent. |
| `AgentNotification` | 1 | 2 | A JSON-RPC notification object. |
| `AgentRequest` | 2 | 3 | A JSON-RPC request object. |
| `Annotations` | 0 | 4 | Optional annotations for the client. The client can use annotations to inform how objects are used or displayed |
| `ArchiveSessionRequest` | 1 | 2 | **UNSTABLE** |
| `ArchiveSessionResponse` | 0 | 1 | **UNSTABLE** |
| `AudioContent` | 2 | 4 | Audio provided to or from an LLM. |
| `AuthAccount` | 1 | 7 | An account or credential the Agent has configured, such as a signed-in user account or an API key. |
| `AuthCapabilities` | 0 | 2 | Authentication capabilities supported by the client. |
| `AuthMethodAgent` | 2 | 4 | Agent handles authentication itself through `authenticate`. |
| `AuthMethodTerminal` | 2 | 6 | Terminal-based authentication method. |
| `AuthStatusCapabilities` | 0 | 1 | Authentication status capabilities supported by the Agent. |
| `AuthStatusRequest` | 0 | 1 | Request parameters for the `auth/status` method. |
| `AuthStatusResponse` | 1 | 3 | Response to the `auth/status` method. |
| `AuthStatusUpdateNotification` | 1 | 3 | Notification the Agent sends when its authentication status changes. |
| `AuthenticateRequest` | 1 | 2 | Request parameters for the authenticate method. |
| `AuthenticateResponse` | 0 | 1 | Response to the `authenticate` method. |
| `AvailableCommand` | 2 | 4 | Information about a command. |
| `AvailableCommandsUpdate` | 1 | 2 | Available commands are ready or have changed |
| `BlobResourceContents` | 2 | 4 | Binary resource contents. |
| `BooleanConfigOptionCapabilities` | 0 | 1 | Capabilities for boolean session configuration options. |
| `BooleanPropertySchema` | 0 | 4 | Schema for boolean properties in an elicitation form. |
| `CancelNotification` | 1 | 2 | Notification to cancel ongoing operations for a session. |
| `CancelRequestNotification` | 1 | 2 | Notification to cancel an ongoing request. |
| `ClientCapabilities` | 0 | 8 | Capabilities supported by the client. |
| `ClientNotification` | 1 | 2 | A JSON-RPC notification object. |
| `ClientRequest` | 2 | 3 | A JSON-RPC request object. |
| `ClientSessionCapabilities` | 0 | 7 | Session-related capabilities supported by the client. |
| `CloseSessionRequest` | 1 | 2 | Request parameters for closing an active session. |
| `CloseSessionResponse` | 0 | 1 | Response from closing a session. |
| `CompactionSummaryChunk` | 2 | 3 | A content block appended to a compaction's summary. A first-seen ID creates an in-progress compaction. Chunks append in receive… |
| `CompactionUpdate` | 2 | 5 | A context compaction upsert. The first notification fixes the compaction's timeline position. Later updates with the same ID… |
| `CompleteElicitationNotification` | 1 | 2 | Notification sent by the agent when a URL-based elicitation is complete. |
| `ConfigOptionUpdate` | 1 | 2 | Session configuration options have been updated. |
| `Content` | 1 | 2 | Standard content block (text, images, resources). |
| `ContentChunk` | 1 | 3 | A streamed item of content |
| `Cost` | 2 | 3 | Cost information for a session. |
| `CreateTerminalRequest` | 2 | 7 | Request to create a new terminal and execute a command. |
| `CreateTerminalResponse` | 1 | 2 | Response containing the ID of the created terminal. |
| `CumulativeUsage` | 1 | 8 | **UNSTABLE** |
| `CurrentModeUpdate` | 1 | 2 | The current mode of the session has changed |
| `CursorCapabilities` | 0 | 2 | **UNSTABLE** |
| `CursorCompactionAnchor` | 2 | 3 | **UNSTABLE** |
| `CursorForkCapabilities` | 0 | 1 | **UNSTABLE** |
| `CursorMessageAnchor` | 2 | 3 | **UNSTABLE** |
| `CursorToolCallAnchor` | 2 | 3 | **UNSTABLE** |
| `CursorUpdate` | 1 | 4 | **UNSTABLE** |
| `DeleteSessionRequest` | 1 | 2 | Request parameters for deleting an existing session from `session/list`. |
| `DeleteSessionResponse` | 0 | 1 | Response from deleting a session. |
| `Diff` | 2 | 4 | A diff representing file modifications. |
| `DisableProviderRequest` | 1 | 2 | **UNSTABLE** |
| `DisableProviderResponse` | 0 | 1 | **UNSTABLE** |
| `ElicitationAcceptAction` | 0 | 1 | The user accepted the elicitation and provided content. |
| `ElicitationCapabilities` | 0 | 3 | Elicitation capabilities supported by the client. |
| `ElicitationFormCapabilities` | 0 | 1 | Form-based elicitation capabilities. |
| `ElicitationRequestScope` | 1 | 1 | Request-scoped elicitation, tied to a specific JSON-RPC request outside of a session (e.g., during auth/configuration phases… |
| `ElicitationSchema` | 0 | 6 | Type-safe elicitation schema for requesting structured user input. |
| `ElicitationSessionScope` | 1 | 2 | Session-scoped elicitation, optionally tied to a specific tool call. |
| `ElicitationUrlCapabilities` | 0 | 1 | URL-based elicitation capabilities. |
| `EmbeddedResource` | 1 | 3 | The contents of a resource, embedded into a prompt or tool call result. |
| `EnumOption` | 2 | 4 | A titled enum option with a const value, human-readable title, and optional description. |
| `EnvVariable` | 2 | 3 | An environment variable to set when launching an MCP server. |
| `Error` | 2 | 3 | JSON-RPC error object. |
| `ErrorStopReason` | 0 | 1 | Details of a failure that ended a child's foreground work. |
| `FileSystemCapabilities` | 0 | 3 | File system capabilities that a client may support. |
| `ForkSessionRequest` | 2 | 8 | **UNSTABLE** |
| `ForkSessionResponse` | 1 | 4 | **UNSTABLE** |
| `HttpHeader` | 2 | 3 | An HTTP header to set when making requests to the MCP server. |
| `ImageContent` | 2 | 5 | An image provided to or from an LLM. |
| `Implementation` | 2 | 4 | Metadata about the implementation of the client or agent. Describes the name and version of an ACP implementation, with an… |
| `InitializeRequest` | 1 | 4 | Request parameters for the initialize method. |
| `InitializeResponse` | 1 | 5 | Response to the `initialize` method. |
| `IntegerPropertySchema` | 0 | 6 | Schema for integer properties in an elicitation form. |
| `KillTerminalRequest` | 2 | 3 | Request to kill a terminal without releasing it. |
| `KillTerminalResponse` | 0 | 1 | Response to `terminal/kill` method |
| `ListProvidersRequest` | 0 | 1 | **UNSTABLE** |
| `ListProvidersResponse` | 1 | 2 | **UNSTABLE** |
| `ListSessionsRequest` | 0 | 4 | Request parameters for listing existing sessions. |
| `ListSessionsResponse` | 1 | 3 | Response from listing sessions. |
| `LoadSessionRequest` | 3 | 7 | Request parameters for loading an existing session. |
| `LoadSessionResponse` | 0 | 3 | Response from loading an existing session. |
| `LogoutCapabilities` | 0 | 1 | Logout capabilities supported by the agent. |
| `LogoutRequest` | 0 | 1 | Request parameters for the logout method. |
| `LogoutResponse` | 0 | 1 | Response to the `logout` method. |
| `McpCapabilities` | 0 | 4 | MCP capabilities supported by the agent |
| `McpError` | 2 | 3 | **UNSTABLE** |
| `McpServerAcp` | 2 | 3 | **UNSTABLE** |
| `McpServerHttp` | 3 | 4 | HTTP transport configuration for MCP. |
| `McpServerSse` | 3 | 4 | SSE transport configuration for MCP. |
| `McpServerStdio` | 4 | 5 | Stdio transport configuration for MCP. |
| `MessageMcpNotification` | 3 | 5 | **UNSTABLE** |
| `MessageMcpRequest` | 3 | 7 | **UNSTABLE** |
| `ModelUsage` | 2 | 3 | **UNSTABLE** |
| `MultiSelectPropertySchema` | 1 | 7 | Schema for multi-select (array) properties in an elicitation form. |
| `NewSessionRequest` | 2 | 6 | Request parameters for creating a new session. |
| `NewSessionResponse` | 1 | 4 | Response from creating a new session. |
| `Notice` | 2 | 4 | Fire-and-forget information for the user. |
| `NumberPropertySchema` | 0 | 6 | Schema for number (floating-point) properties in an elicitation form. |
| `PermissionOption` | 3 | 4 | An option presented to the user when requesting permission. |
| `Plan` | 1 | 2 | A checklist sent with the `plan` session update. |
| `PlanCapabilities` | 0 | 1 | Capabilities for receiving `plan_update` and `plan_removed` session updates. |
| `PlanEntry` | 3 | 4 | A single entry in the execution plan. |
| `PlanItems` | 2 | 3 | A plan represented as structured entries. |
| `PlanMarkdown` | 2 | 4 | A plan represented as Markdown. |
| `PlanRemoved` | 1 | 2 | Removal notice for a plan identified by ID. |
| `PlanUpdate` | 1 | 2 | A content update for a plan identified by ID. |
| `PromptCapabilities` | 0 | 4 | Prompt capabilities supported by the agent in `session/prompt` requests. |
| `PromptRequest` | 2 | 3 | Request parameters for sending a user prompt to the agent. |
| `PromptResponse` | 1 | 2 | Response from processing a user prompt. |
| `PromptSuggestion` | 1 | 2 | **UNSTABLE** |
| `PromptSuggestionsAudioCapabilities` | 0 | 1 | **UNSTABLE** |
| `PromptSuggestionsCapabilities` | 0 | 4 | **UNSTABLE** |
| `PromptSuggestionsEmbeddedContextCapabilities` | 0 | 1 | **UNSTABLE** |
| `PromptSuggestionsImageCapabilities` | 0 | 1 | **UNSTABLE** |
| `PromptSuggestionsUpdate` | 1 | 2 | **UNSTABLE** |
| `ProviderCurrentConfig` | 2 | 3 | **UNSTABLE** |
| `ProviderInfo` | 3 | 5 | **UNSTABLE** |
| `ProvidersCapabilities` | 0 | 1 | **UNSTABLE** |
| `ProxyNotification` | 1 | 2 | A JSON-RPC notification object. |
| `ProxyRequest` | 2 | 3 | A JSON-RPC request object. |
| `ProxySuccessorNotification` | 1 | 3 | **UNSTABLE** |
| `ProxySuccessorRequest` | 1 | 3 | **UNSTABLE** |
| `QuotaCapabilities` | 0 | 1 | **UNSTABLE** |
| `QuotaMeter` | 1 | 11 | **UNSTABLE** |
| `QuotaPool` | 2 | 7 | **UNSTABLE** |
| `QuotaStatusRequest` | 0 | 1 | **UNSTABLE** |
| `QuotaStatusResponse` | 1 | 2 | **UNSTABLE** |
| `QuotaStatusUpdateNotification` | 1 | 2 | **UNSTABLE** |
| `ReadTextFileRequest` | 2 | 5 | Request to read content from a text file. |
| `ReadTextFileResponse` | 1 | 2 | Response containing the contents of a text file. |
| `ReleaseTerminalRequest` | 2 | 3 | Request to release a terminal and free its resources. |
| `ReleaseTerminalResponse` | 0 | 1 | Response to terminal/release method |
| `RequestPermissionRequest` | 3 | 4 | Request for user permission to execute a tool call. |
| `RequestPermissionResponse` | 1 | 2 | Response to a permission request. |
| `RequiresActionStateUpdate` | 0 | 1 | Foreground work is blocked on user action. |
| `ResourceLink` | 2 | 8 | A resource that the server is capable of reading, included in a prompt or tool call result. |
| `ResumeSessionRequest` | 2 | 7 | Request parameters for resuming an existing session. |
| `ResumeSessionResponse` | 0 | 3 | Response from resuming an existing session. |
| `RunningStateUpdate` | 0 | 1 | Foreground work is in progress. |
| `SelectedPermissionOutcome` | 1 | 2 | The user selected one of the provided options. |
| `SessionAdditionalDirectoriesCapabilities` | 0 | 1 | Capabilities for additional session directories support. |
| `SessionArchiveCapabilities` | 0 | 1 | **UNSTABLE** |
| `SessionCancelCapabilities` | 0 | 1 | Capability to cancel work in a subagent session without ending that session. |
| `SessionCapabilities` | 0 | 12 | Session capabilities supported by the agent. |
| `SessionCloseCapabilities` | 0 | 1 | Capabilities for the `session/close` method. |
| `SessionConfigBoolean` | 1 | 1 | A boolean on/off toggle session configuration option payload. |
| `SessionConfigOptionsCapabilities` | 0 | 2 | Session configuration option capabilities supported by the client. |
| `SessionConfigSelect` | 2 | 2 | A single-value selector (dropdown) session configuration option payload. |
| `SessionConfigSelectGroup` | 3 | 4 | A group of possible values for a session configuration option. |
| `SessionConfigSelectOption` | 2 | 4 | A possible value for a session configuration option. |
| `SessionDeleteCapabilities` | 0 | 1 | Capabilities for the `session/delete` method. |
| `SessionForkCapabilities` | 0 | 1 | **UNSTABLE** |
| `SessionInfo` | 2 | 7 | Information about a session returned by session/list |
| `SessionInfoUpdate` | 0 | 3 | Update to session metadata. All fields are optional to support partial updates. |
| `SessionListCapabilities` | 0 | 1 | Capabilities for the `session/list` method. |
| `SessionMessage` | 1 | 7 | An upsert for an inter-session message. |
| `SessionMessageChunk` | 2 | 3 | A streamed content block of an inter-session message. |
| `SessionMode` | 2 | 4 | A mode the agent can operate in. |
| `SessionModeState` | 2 | 3 | The set of modes and the one currently active. |
| `SessionNotification` | 2 | 3 | Notification containing a session update from the agent. |
| `SessionOptionsCapabilities` | 0 | 1 | Capabilities for the `session/options` method. |
| `SessionOptionsRequest` | 1 | 4 | Request parameters for `session/options`, which returns the config options a session would start with, without creating or… |
| `SessionOptionsResponse` | 0 | 3 | Response from `session/options`. |
| `SessionReference` | 1 | 2 | A display-only reference to another session that this tool call operates on, such as a subagent it created, delegated to, or is… |
| `SessionResumeCapabilities` | 0 | 1 | Capabilities for the `session/resume` method. |
| `SessionStatusCapabilities` | 0 | 1 | **UNSTABLE** |
| `SessionStatusRequest` | 1 | 2 | **UNSTABLE** |
| `SessionStatusResponse` | 1 | 2 | **UNSTABLE** |
| `SessionSystemPromptCapabilities` | 0 | 2 | Capabilities for client-provided system prompts. |
| `SessionSystemPromptModeCapabilities` | 0 | 2 | System prompt delivery modes the agent supports in addition to `append`. |
| `SessionSystemPromptOverrideCapabilities` | 0 | 1 | Capabilities for the `override` system prompt mode. |
| `SessionTitleCapabilities` | 0 | 1 | Capabilities for the `session/set_title` method. |
| `SetProviderRequest` | 3 | 5 | **UNSTABLE** |
| `SetProviderResponse` | 0 | 1 | **UNSTABLE** |
| `SetSessionConfigOptionResponse` | 1 | 2 | Response to `session/set_config_option` method. |
| `SetSessionModeRequest` | 2 | 3 | Request parameters for setting a session mode. |
| `SetSessionModeResponse` | 0 | 1 | Response to `session/set_mode` method. |
| `SetSessionTitleRequest` | 2 | 3 | Request parameters for setting the title of a session. |
| `SetSessionTitleResponse` | 1 | 2 | Response from setting the title of a session. |
| `StringMultiSelectItems` | 1 | 2 | String item schema for multi-select enum properties. |
| `StringPropertySchema` | 0 | 10 | Schema for string properties in an elicitation form. |
| `SubagentCapabilities` | 0 | 1 | Capability marker for exposing reusable child sessions as restricted ACP sessions. |
| `SubagentSessionCapabilities` | 0 | 2 | Client-initiated session mutations permitted for a specific subagent session. |
| `SubagentUpdate` | 1 | 8 | Notification that the enclosing parent session created and owns a child session. |
| `SystemPrompt` | 2 | 3 | Client-provided system-level instructions for a session. |
| `Terminal` | 1 | 2 | Embed a terminal created with `terminal/create` by its id. |
| `TerminalExitStatus` | 0 | 3 | Exit status of a terminal command. |
| `TerminalOutputRequest` | 2 | 3 | Request to get the current output and status of a terminal. |
| `TerminalOutputResponse` | 2 | 4 | Response containing the terminal output and exit status. |
| `TextContent` | 1 | 3 | Text provided to or from an LLM. |
| `TextResourceContents` | 2 | 4 | Text-based resource contents. |
| `TitledMultiSelectItems` | 1 | 2 | Items definition for titled multi-select enum properties. |
| `TokenUsage` | 1 | 3 | **UNSTABLE** |
| `ToolCall` | 2 | 10 | Represents a tool call that the language model has requested. |
| `ToolCallLocation` | 1 | 3 | A file location being accessed or modified by a tool. |
| `ToolCallUpdate` | 1 | 10 | An update to an existing tool call. |
| `UnarchiveSessionRequest` | 1 | 2 | **UNSTABLE** |
| `UnarchiveSessionResponse` | 0 | 1 | **UNSTABLE** |
| `UnknownStateUpdate` | 0 | 1 | The Agent cannot currently determine foreground activity. |
| `UnstructuredCommandInput` | 1 | 2 | All text that was typed after the command name is provided as input. |
| `Usage` | 1 | 7 | **UNSTABLE** |
| `UsageUpdate` | 2 | 5 | Context window and cost update for a session. |
| `WaitForTerminalExitRequest` | 2 | 3 | Request to wait for a terminal command to exit. |
| `WaitForTerminalExitResponse` | 0 | 3 | Response containing the exit status of a terminal command. |
| `WriteTextFileRequest` | 3 | 4 | Request to write content to a text file. |
| `WriteTextFileResponse` | 0 | 1 | Response to `fs/write_text_file` |

## Type Aliases (30)

| Alias | Underlying Type | Summary |
| :--- | :--- | :--- |
| `AuthMethodId` | `String` | Typed identifier used for auth method values on the wire. |
| `CompactionCapabilities` | `Map<String, Object?>` | Client support for ID-addressed context compaction updates. |
| `CompactionId` | `String` | Unique identifier for a context compaction within a session. |
| `CursorId` | `String` | **UNSTABLE** |
| `ElicitationId` | `String` | Unique identifier for an elicitation. |
| `ExtNotification` | `Object?` | Allows either side to send an arbitrary notification that is not part of the ACP spec. Extension notifications provide a way to… |
| `ExtRequest` | `Object?` | Allows for sending an arbitrary request that is not part of the ACP spec. Extension methods provide a way to add custom… |
| `ExtResponse` | `Object?` | Allows for sending an arbitrary response to an extension request that is not part of the ACP spec. Extension methods provide a… |
| `InitializeProxyRequest` | `InitializeRequest` | **UNSTABLE** |
| `InitializeProxyResponse` | `InitializeResponse` | **UNSTABLE** |
| `McpRequestId` | `String` | **UNSTABLE** |
| `McpServerAcpId` | `String` | **UNSTABLE** |
| `MessageId` | `String` | Unique identifier for a message within a session. |
| `NoticeCapabilities` | `Map<String, Object?>` | Client support for presenting live notices to the user. |
| `PermissionOptionId` | `String` | Unique identifier for a permission option. |
| `PlanId` | `String` | Unique identifier for a plan within a session. |
| `ProtocolVersion` | `int` | Protocol version identifier. |
| `ProviderId` | `String` | **UNSTABLE** |
| `ProxySuccessorResponse` | `Object?` | **UNSTABLE** |
| `QuotaMeterId` | `String` | **UNSTABLE** |
| `QuotaPoolId` | `String` | **UNSTABLE** |
| `SessionConfigGroupId` | `String` | Unique identifier for a session configuration option value group. |
| `SessionConfigId` | `String` | Unique identifier for a session configuration option. |
| `SessionConfigValueId` | `String` | Unique identifier for a session configuration option value. |
| `SessionCursorsCapabilities` | `Map<String, Object?>` | **UNSTABLE** |
| `SessionId` | `String` | A unique identifier for a conversation session between a client and agent. |
| `SessionModeId` | `String` | Unique identifier for a Session Mode. |
| `TerminalId` | `String` | Typed identifier used for terminal values on the wire. |
| `TokenUsageCapabilities` | `Map<String, Object?>` | **UNSTABLE** |
| `ToolCallId` | `String` | Unique identifier for a tool call within a session. |

