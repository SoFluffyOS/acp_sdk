---
order: 5
---

# ACP V2 Unstable Reference

Generated from `agentclientprotocol/agent-client-protocol` release `schema-v2.0.0-beta.8` (unstable channel, wire protocol `v2`).

```dart
import 'package:acp_sdk/v2_unstable.dart';
```

## Track Metadata

- **Track ID:** `v2_unstable`
- **Upstream tag:** `schema-v2.0.0-beta.8`
- **Protocol version:** `2`
- **Schema definitions:** `309`
- **RPC methods:** `36`

## Agent Methods (`AcpAgentClient` / `AcpAgentHandler`)

| Constant Key | Wire Method |
| :--- | :--- |
| `initialize` | `initialize` |
| `auth_login` | `auth/login` |
| `providers_list` | `providers/list` |
| `providers_set` | `providers/set` |
| `providers_disable` | `providers/disable` |
| `session_new` | `session/new` |
| `session_set_config_option` | `session/set_config_option` |
| `session_prompt` | `session/prompt` |
| `session_cancel` | `session/cancel` |
| `mcp_message` | `mcp/message` |
| `session_list` | `session/list` |
| `session_delete` | `session/delete` |
| `session_fork` | `session/fork` |
| `session_rewind` | `session/rewind` |
| `session_archive` | `session/archive` |
| `session_unarchive` | `session/unarchive` |
| `session_status` | `session/status` |
| `session_options` | `session/options` |
| `session_set_title` | `session/set_title` |
| `session_resume` | `session/resume` |
| `session_close` | `session/close` |
| `tool_call_cancel` | `tool_call/cancel` |
| `terminal_cancel` | `terminal/cancel` |
| `auth_logout` | `auth/logout` |
| `auth_status` | `auth/status` |
| `quota_status` | `quota/status` |

## Client Methods (`AcpClientPeer` / `AcpClientHandler`)

| Constant Key | Wire Method |
| :--- | :--- |
| `session_request_permission` | `session/request_permission` |
| `session_update` | `session/update` |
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

## Extensible Enums (23)

Generated as zero-cost Dart `extension type const` wrappers. Unknown wire values are accepted and round-tripped losslessly.

| Type | Known Wire Values | Summary |
| :--- | :--- | :--- |
| `AuthState` | `authenticated`, `unauthenticated`, `not_required`, `unknown` | The Agent's authentication state. |
| `CompactionStatus` | `in_progress`, `completed`, `failed`, `cancelled` | Lifecycle state of a context compaction. |
| `CursorAnchorPosition` | `before`, `after` | **UNSTABLE** |
| `DiffFileType` | `text`, `binary`, `directory`, `symlink` | Kind of file content represented by a diff change. |
| `DiffPatchFormat` | `git_patch` | Text patch format used by `DiffPatch`. |
| `ElicitationSchemaType` | `object` | Type discriminator for elicitation schemas. |
| `ErrorCode` | `-32700`, `-32600`, `-32601`, `-32602`, `-32603`, `-32800`, `-32000`, `-32002`, … (11 total) | Predefined error codes for common JSON-RPC and ACP-specific errors. |
| `IconTheme` | `light`, `dark` | Theme an icon is designed for. |
| `LlmProtocol` | `anthropic`, `openai`, `azure`, `vertex`, `bedrock` | **UNSTABLE** |
| `NoticeSeverity` | `info`, `warning`, `error` | Severity hint for a session notice. |
| `PermissionOptionKind` | `allow_once`, `allow_always`, `reject_once`, `reject_always` | The type of permission option being presented to the user. |
| `PlanEntryPriority` | `high`, `medium`, `low` | Priority levels for plan entries. |
| `PlanEntryStatus` | `pending`, `in_progress`, `completed`, `cancelled` | Status of a plan entry in the execution flow. |
| `QuotaMeterStatus` | `ok`, `warning`, `exceeded` | **UNSTABLE** |
| `QuotaPoolState` | `available`, `exhausted`, `unavailable` | **UNSTABLE** |
| `Role` | `assistant`, `user` | The sender or recipient of messages and data in a conversation. |
| `SessionArchiveFilter` | `exclude`, `include`, `only` | **UNSTABLE** |
| `SessionConfigOptionCategory` | `mode`, `model`, `model_config`, `speed`, `thought_level` | Semantic category for a session configuration option. |
| `SessionStatus` | `open`, `saved` | **UNSTABLE** |
| `StringFormat` | `email`, `uri`, `date`, `date-time` | String format types for string properties in elicitation schemas. |
| `SystemPromptMode` | `append`, `override` | How the Agent combines a Client-provided system prompt with its own instructions. |
| `ToolCallStatus` | `pending`, `in_progress`, `paused`, `completed`, `failed`, `cancelled` | Execution status of a tool call. |
| `ToolKind` | `read`, `edit`, `delete`, `move`, `search`, `execute`, `think`, `fetch`, … (10 total) | Categories of tools that can be invoked. |

## Sealed Unions (34)

Generated as Dart 3 `sealed class` hierarchies with a forward-compatible `*Unknown` fallback variant for unrecognized wire shapes.

| Type | Variants | Summary |
| :--- | :---: | :--- |
| `AgentResponse` | 2 | A JSON-RPC response object. |
| `AuthMethod` | 3 | Describes an available authentication method. |
| `AvailableCommand` | 3 | A command the Agent advertises to the Client. |
| `AvailableCommandInput` | 2 | The input specification for a command. |
| `BackgroundWork` | 4 | One piece of work running independently of the session's foreground work. |
| `ClientResponse` | 2 | A JSON-RPC response object. |
| `ContentBlock` | 7 | Content blocks represent displayable information in the Agent Client Protocol. |
| `CreateElicitationRequest` | 3 | Request from the Agent to elicit structured user input. |
| `CreateElicitationResponse` | 4 | Response from the Client to an elicitation request. |
| `CursorAnchor` | 7 | **UNSTABLE** |
| `DiffChange` | 6 | One file-level change described by a `Diff`. |
| `ElicitationContentValue` | 6 | Allowed wire representations for `ElicitationContentValue`. |
| `ElicitationFormMode` | 2 | Form-based elicitation mode where the Client renders a form from the provided schema. |
| `ElicitationPropertySchema` | 6 | Property schema for elicitation form fields. |
| `ElicitationUrlMode` | 2 | URL-based elicitation mode where the Client directs the user to a URL. |
| `EmbeddedResourceResource` | 2 | Resource content that can be embedded in a message. |
| `ErrorData` | 4 | Schema for the `data` field of an error: the shapes ACP defines, or any other value. |
| `IdleStateUpdate` | 8 | No foreground work is active. Background activity may continue. |
| `InitialSessionConfigOption` | 3 | An initial value for a config option, sent in `configOptions` on a session setup request. |
| `McpServer` | 4 | Configuration for connecting to an MCP (Model Context Protocol) server. |
| `MessageMcpResponse` | 2 | **UNSTABLE** |
| `MultiSelectItems` | 3 | Items for a multi-select (array) property schema. |
| `PlanUpdateContent` | 3 | Updated content for a plan. |
| `ProxyResponse` | 2 | A JSON-RPC response object. |
| `ReplayFrom` | 2 | Inclusive cursor describing where replayed session history begins. |
| `RequestId` | 2 | A JSON-RPC request ID: a string or an integer. Unlike base JSON-RPC, it MUST NOT be `null`. |
| `RequestPermissionOutcome` | 3 | The outcome of a permission request. |
| `RequestPermissionSubject` | 3 | The operation requiring permission. |
| `SessionConfigOption` | 3 | A session configuration option selector and its current state. |
| `SessionConfigSelectOptions` | 2 | Possible values for a session configuration option. |
| `SessionUpdate` | 29 | Different types of updates that can be sent while a session exists. |
| `SetSessionConfigOptionRequest` | 3 | Request parameters for setting a session configuration option. |
| `StateUpdate` | 5 | A snapshot of the session's aggregate foreground activity. |
| `ToolCallContent` | 5 | Content produced by a tool call. |

## Data Models (223)

Immutable Dart classes preserving unknown JSON fields in `extra` and honoring `x-deserialize-*` schema hints.

| Model | Required Fields | Total Fields | Summary |
| :--- | :---: | :---: | :--- |
| `AgentAuthCapabilities` | 0 | 2 | Authentication-related extension capabilities supported by the Agent. |
| `AgentCapabilities` | 0 | 5 | Capabilities supported by the Agent. |
| `AgentMessage` | 1 | 3 | An Agent message upsert. |
| `AgentNotification` | 1 | 2 | A JSON-RPC notification object. |
| `AgentRequest` | 2 | 3 | A JSON-RPC request object. |
| `AgentThought` | 1 | 3 | An Agent thought or reasoning message upsert. |
| `Annotations` | 0 | 4 | Optional annotations for the Client. The Client can use annotations to inform how objects are used or displayed |
| `ArchiveSessionRequest` | 1 | 2 | **UNSTABLE** |
| `ArchiveSessionResponse` | 0 | 1 | **UNSTABLE** |
| `AudioContent` | 2 | 4 | Audio provided to or from an LLM. |
| `AuthAccount` | 1 | 7 | An account or credential the Agent has configured, such as a signed-in user account or an API key. |
| `AuthMethodAgent` | 2 | 4 | Agent handles authentication itself through `auth/login`. |
| `AuthMethodTerminal` | 2 | 6 | Terminal-based authentication method. |
| `AuthStatusCapabilities` | 0 | 1 | Authentication status capabilities supported by the Agent. |
| `AuthStatusRequest` | 0 | 1 | Request parameters for the `auth/status` method. |
| `AuthStatusResponse` | 1 | 3 | Response to the `auth/status` method. |
| `AuthStatusUpdateNotification` | 1 | 3 | Notification the Agent sends when its authentication status changes. |
| `AvailableCommandsUpdate` | 1 | 2 | Available commands are ready or have changed |
| `BackgroundSubagent` | 1 | 2 | A listed subagent session associated with this session through `subagent_update`. |
| `BackgroundTerminal` | 1 | 2 | A listed terminal running in the background. |
| `BackgroundToolCall` | 1 | 2 | A listed tool call whose work continues in the background. |
| `BlobResourceContents` | 2 | 4 | Binary resource contents. |
| `BooleanPropertySchema` | 0 | 4 | Schema for boolean properties in an elicitation form. |
| `CancelRequestNotification` | 1 | 2 | Notification to cancel an ongoing request. |
| `CancelSessionNotification` | 1 | 2 | Cancels the named session's active foreground work and earlier prompts not yet inserted. It does not cancel later submissions… |
| `CancelTerminalRequest` | 2 | 3 | Request parameters for cancelling one terminal. |
| `CancelTerminalResponse` | 0 | 1 | Response from cancelling a terminal. |
| `CancelToolCallRequest` | 2 | 3 | Request parameters for cancelling one tool call. |
| `CancelToolCallResponse` | 0 | 1 | Response from cancelling a tool call. |
| `CancelledPermissionOutcome` | 0 | 1 | The request was not approved and no option was selected. |
| `ClientAuthCapabilities` | 0 | 2 | Authentication capabilities supported by the Client. |
| `ClientCapabilities` | 0 | 4 | Capabilities supported by the Client. |
| `ClientNotification` | 1 | 2 | A JSON-RPC notification object. |
| `ClientRequest` | 2 | 3 | A JSON-RPC request object. |
| `ClientSessionCapabilities` | 0 | 4 | **UNSTABLE** |
| `CloseSessionRequest` | 1 | 2 | Request parameters for closing an active session. |
| `CloseSessionResponse` | 0 | 1 | Response from closing a session. |
| `Command` | 2 | 4 | A slash command the user can invoke by including it in a prompt. |
| `CommandPermissionSubject` | 2 | 5 | Permission request details for a command. |
| `CommandsCapabilities` | 0 | 2 | **UNSTABLE** |
| `CommandsSkillCapabilities` | 0 | 1 | **UNSTABLE** |
| `CompactionSummaryChunk` | 2 | 3 | A content block appended to a compaction's summary. A first-seen ID creates an in-progress compaction. Chunks append in receive… |
| `CompactionUpdate` | 1 | 5 | A context compaction upsert. The first notification fixes the compaction's timeline position. Later updates with the same ID… |
| `CompleteElicitationNotification` | 1 | 2 | Notification sent by the Agent when a URL-based elicitation is complete. |
| `ConfigOptionUpdate` | 1 | 2 | Session configuration options have been updated. |
| `Content` | 1 | 2 | Standard content block (text, images, resources). |
| `ContentChunk` | 2 | 3 | A streamed item of message content. |
| `Cost` | 2 | 3 | Cost information for a session. |
| `CumulativeUsage` | 1 | 8 | **UNSTABLE** |
| `CursorCapabilities` | 0 | 3 | **UNSTABLE** |
| `CursorCompactionAnchor` | 2 | 3 | **UNSTABLE** |
| `CursorForkCapabilities` | 0 | 1 | **UNSTABLE** |
| `CursorMessageAnchor` | 2 | 3 | **UNSTABLE** |
| `CursorRewindCapabilities` | 0 | 1 | **UNSTABLE** |
| `CursorToolCallAnchor` | 2 | 3 | **UNSTABLE** |
| `CursorUpdate` | 1 | 4 | **UNSTABLE** |
| `DeleteSessionRequest` | 1 | 2 | Request parameters for deleting an existing session from `session/list`. |
| `DeleteSessionResponse` | 0 | 1 | Response from deleting a session. |
| `Diff` | 1 | 3 | File changes produced by a tool call. |
| `DiffPatch` | 2 | 3 | Renderable patch text and its format. |
| `DiffPathChange` | 1 | 1 | Operation metadata for add, delete, and modify changes. |
| `DiffPathPairChange` | 2 | 2 | Operation metadata for move and copy changes. |
| `DisableProviderRequest` | 1 | 2 | **UNSTABLE** |
| `DisableProviderResponse` | 0 | 1 | **UNSTABLE** |
| `ElicitationAcceptAction` | 0 | 1 | The user accepted the elicitation and provided content. |
| `ElicitationCapabilities` | 0 | 3 | Elicitation capabilities supported by the Client. |
| `ElicitationFormCapabilities` | 0 | 1 | Form-based elicitation capabilities. |
| `ElicitationRequestScope` | 1 | 1 | Request-scoped elicitation, tied to a specific JSON-RPC request outside of a session (e.g., during auth/configuration phases… |
| `ElicitationSchema` | 2 | 6 | Type-safe elicitation schema for requesting structured user input. |
| `ElicitationSessionScope` | 1 | 2 | Session-scoped elicitation, optionally tied to a specific tool call. |
| `ElicitationUrlCapabilities` | 0 | 1 | URL-based elicitation capabilities. |
| `EmbeddedResource` | 1 | 3 | The contents of a resource, embedded into a prompt or tool call result. |
| `EnumOption` | 2 | 4 | A titled enum option with a const value, human-readable title, and optional description. |
| `EnvVariable` | 2 | 3 | An environment variable to set when launching a process. |
| `Error` | 2 | 3 | JSON-RPC error object. |
| `ErrorStopReason` | 0 | 1 | Details of a failure that ended active work. |
| `ForkSessionRequest` | 2 | 8 | **UNSTABLE** |
| `ForkSessionResponse` | 1 | 4 | **UNSTABLE** |
| `HttpHeader` | 2 | 3 | An HTTP header to set when making requests to the MCP server. |
| `Icon` | 1 | 5 | An optionally-sized icon that can be displayed in a user interface. |
| `ImageContent` | 2 | 5 | An image provided to or from an LLM. |
| `Implementation` | 2 | 4 | Metadata about the implementation of the Client or Agent. Describes the name and version of an ACP implementation, with an… |
| `InitializeRequest` | 2 | 4 | Request parameters for the initialize method. |
| `InitializeResponse` | 2 | 5 | Response to the `initialize` method. |
| `IntegerPropertySchema` | 0 | 6 | Schema for integer properties in an elicitation form. |
| `ListProvidersRequest` | 0 | 1 | **UNSTABLE** |
| `ListProvidersResponse` | 1 | 2 | **UNSTABLE** |
| `ListSessionsRequest` | 0 | 4 | Request parameters for listing existing sessions. |
| `ListSessionsResponse` | 1 | 3 | Response from listing sessions. |
| `LoginAuthRequest` | 1 | 2 | Request parameters for the `auth/login` method. |
| `LoginAuthResponse` | 0 | 1 | Response to the `auth/login` method. |
| `LogoutAuthRequest` | 0 | 1 | Request parameters for the `auth/logout` method. |
| `LogoutAuthResponse` | 0 | 1 | Response to the `auth/logout` method. |
| `McpAcpCapabilities` | 0 | 1 | **UNSTABLE** |
| `McpCapabilities` | 0 | 4 | MCP capabilities supported by the Agent for session lifecycle requests. |
| `McpError` | 2 | 3 | **UNSTABLE** |
| `McpHttpCapabilities` | 0 | 1 | Capabilities for HTTP MCP server transports. |
| `McpServerAcp` | 2 | 3 | **UNSTABLE** |
| `McpServerHttp` | 2 | 4 | HTTP transport configuration for MCP. |
| `McpServerStdio` | 2 | 5 | Stdio transport configuration for MCP. |
| `McpStdioCapabilities` | 0 | 1 | Capabilities for stdio MCP server transports. |
| `MessageMcpNotification` | 3 | 5 | **UNSTABLE** |
| `MessageMcpRequest` | 3 | 7 | **UNSTABLE** |
| `ModelUsage` | 2 | 3 | **UNSTABLE** |
| `MultiSelectPropertySchema` | 1 | 7 | Schema for multi-select (array) properties in an elicitation form. |
| `NewSessionRequest` | 1 | 6 | Request parameters for creating a new session. |
| `NewSessionResponse` | 1 | 4 | Response from creating a new session. |
| `Notice` | 2 | 4 | Fire-and-forget information for the user. |
| `NumberPropertySchema` | 0 | 6 | Schema for number (floating-point) properties in an elicitation form. |
| `PermissionOption` | 3 | 4 | An option presented to the user when requesting permission. |
| `PlanEntry` | 3 | 4 | A single entry in the execution plan. |
| `PlanItems` | 2 | 3 | A plan represented as structured entries. |
| `PlanMarkdown` | 2 | 4 | A plan represented as Markdown. |
| `PlanRemoved` | 1 | 2 | Removal notice for a plan identified by ID. |
| `PlanUpdate` | 1 | 2 | A content update for a plan identified by ID. |
| `PromptAudioCapabilities` | 0 | 1 | Capabilities for audio content in prompt requests. |
| `PromptCapabilities` | 0 | 5 | Prompt capabilities supported by the Agent in `session/prompt` requests. |
| `PromptEmbeddedContextCapabilities` | 0 | 1 | Capabilities for embedded context in prompt requests. |
| `PromptImageCapabilities` | 0 | 1 | Capabilities for image content in prompt requests. |
| `PromptRequest` | 2 | 4 | Request parameters for sending a user prompt to the Agent. |
| `PromptResponse` | 1 | 2 | Response acknowledging that a user prompt was inserted into the ACP conversation. |
| `PromptSkillCapabilities` | 0 | 2 | **UNSTABLE** |
| `PromptSkillInlineCapabilities` | 0 | 1 | **UNSTABLE** |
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
| `QuotaExceededErrorData` | 0 | 4 | **UNSTABLE** |
| `QuotaMeter` | 1 | 11 | **UNSTABLE** |
| `QuotaPool` | 2 | 7 | **UNSTABLE** |
| `QuotaStatusRequest` | 0 | 1 | **UNSTABLE** |
| `QuotaStatusResponse` | 1 | 2 | **UNSTABLE** |
| `QuotaStatusUpdateNotification` | 1 | 2 | **UNSTABLE** |
| `ReplayComplete` | 0 | 1 | Marks the end of the history replay requested by `session/resume`. |
| `ReplayFromStart` | 0 | 1 | Inclusive replay cursor requesting replay from the start of retained conversation history. |
| `RequestPermissionRequest` | 3 | 6 | Request for user permission to proceed with an operation. |
| `RequestPermissionResponse` | 1 | 2 | Response to a permission request. |
| `RequiresActionStateUpdate` | 0 | 2 | The foreground workflow as a whole is blocked on user action. |
| `ResourceLink` | 2 | 9 | A link to a resource that the receiver may be able to read, included in a prompt or tool call result. |
| `ResumeSessionRequest` | 2 | 8 | Request parameters for resuming an existing session. |
| `ResumeSessionResponse` | 0 | 3 | Response from resuming an existing session. |
| `RewindSessionRequest` | 2 | 3 | **UNSTABLE** |
| `RewindSessionResponse` | 0 | 1 | **UNSTABLE** |
| `RunningStateUpdate` | 0 | 2 | Foreground work is in progress. |
| `SelectedPermissionOutcome` | 1 | 2 | Identifies the option the user chose, whether it allows or rejects the operation. |
| `SessionAdditionalDirectoriesCapabilities` | 0 | 1 | Capabilities for additional session directories support. |
| `SessionArchiveCapabilities` | 0 | 1 | **UNSTABLE** |
| `SessionCancelCapabilities` | 0 | 1 | Capability to cancel work in a subagent session without ending that session. |
| `SessionCapabilities` | 0 | 11 | Session capabilities supported by the Agent. |
| `SessionConfigBoolean` | 1 | 1 | A boolean on/off toggle session configuration option payload. |
| `SessionConfigSelect` | 2 | 2 | A single-value selector (dropdown) session configuration option payload. |
| `SessionConfigSelectGroup` | 3 | 4 | A group of possible values for a session configuration option. |
| `SessionConfigSelectOption` | 2 | 4 | A possible value for a session configuration option. |
| `SessionDeleteCapabilities` | 0 | 1 | Capabilities for the `session/delete` method. |
| `SessionForkCapabilities` | 0 | 1 | **UNSTABLE** |
| `SessionInfo` | 2 | 7 | Information about a session returned by session/list |
| `SessionInfoUpdate` | 0 | 3 | Update to session metadata. All fields are optional to support partial updates. |
| `SessionMessage` | 1 | 7 | An upsert for an inter-session message. |
| `SessionMessageChunk` | 2 | 3 | A streamed content block of an inter-session message. |
| `SessionNotFoundErrorData` | 1 | 2 | Data for the `-32002` (Resource not found) error when a session-scoped request names a session that does not exist or is not… |
| `SessionOptionsCapabilities` | 0 | 1 | Capabilities for the `session/options` method. |
| `SessionOptionsRequest` | 1 | 4 | Request parameters for `session/options`, which returns the config options a session would start with, without creating or… |
| `SessionOptionsResponse` | 0 | 3 | Response from `session/options`. |
| `SessionReference` | 1 | 2 | A display-only reference to another session that this tool call operates on, such as a subagent it created, delegated to, or is… |
| `SessionRewindCapabilities` | 0 | 1 | **UNSTABLE** |
| `SessionRewound` | 1 | 2 | **UNSTABLE** |
| `SessionStatusCapabilities` | 0 | 1 | **UNSTABLE** |
| `SessionStatusRequest` | 1 | 2 | **UNSTABLE** |
| `SessionStatusResponse` | 1 | 3 | **UNSTABLE** |
| `SessionSystemPromptCapabilities` | 0 | 2 | Capabilities for Client-provided system prompts. |
| `SessionSystemPromptModeCapabilities` | 0 | 2 | System prompt delivery modes the Agent supports in addition to `append`. |
| `SessionSystemPromptOverrideCapabilities` | 0 | 1 | Capabilities for the `override` system prompt mode. |
| `SessionTitleCapabilities` | 0 | 1 | Capabilities for the `session/set_title` method. |
| `SetProviderRequest` | 3 | 5 | **UNSTABLE** |
| `SetProviderResponse` | 0 | 1 | **UNSTABLE** |
| `SetSessionConfigOptionResponse` | 1 | 2 | Response to `session/set_config_option` method. |
| `SetSessionTitleRequest` | 2 | 3 | Request parameters for setting the title of a session. |
| `SetSessionTitleResponse` | 1 | 2 | Response from setting the title of a session. |
| `Skill` | 2 | 4 | **UNSTABLE** |
| `SkillReference` | 1 | 2 | **UNSTABLE** |
| `StringMultiSelectItems` | 1 | 2 | String item schema for multi-select enum properties. |
| `StringPropertySchema` | 0 | 9 | Schema for string properties in an elicitation form. |
| `SubagentSessionCapabilities` | 0 | 2 | Client-initiated session mutations permitted for a specific subagent session. |
| `SubagentUpdate` | 1 | 8 | Notification that the enclosing parent session created and owns a child session. |
| `SystemPrompt` | 2 | 3 | Client-provided system-level instructions for a session. |
| `Terminal` | 1 | 2 | A display-only reference to an Agent-owned terminal. |
| `TerminalAuthCapabilities` | 0 | 1 | Capabilities for terminal authentication methods. |
| `TerminalCancelCapabilities` | 0 | 1 | Capability to cancel a terminal with `terminal/cancel`. |
| `TerminalCapabilities` | 0 | 2 | Client-initiated controls a terminal currently supports. |
| `TerminalExitStatus` | 0 | 3 | Exit information for an Agent-owned terminal. |
| `TerminalOutput` | 1 | 2 | An authoritative replacement snapshot of terminal output bytes. |
| `TerminalOutputChunk` | 2 | 3 | A chunk of bytes appended to an Agent-owned terminal's output. |
| `TerminalSize` | 2 | 3 | The size of an Agent-owned terminal in character cells. |
| `TerminalUpdate` | 1 | 8 | An upsert for the stored state of an Agent-owned terminal. |
| `TextCommandInput` | 1 | 2 | All text that was typed after the command name is provided as input. |
| `TextContent` | 1 | 3 | Text provided to or from an LLM. |
| `TextResourceContents` | 2 | 4 | Text-based resource contents. |
| `TitledMultiSelectItems` | 1 | 2 | Titled multi-select items use `anyOf` and omit `type`. |
| `TokenUsage` | 1 | 3 | **UNSTABLE** |
| `ToolCallCancelCapabilities` | 0 | 1 | Capability to cancel a tool call with `tool_call/cancel`. |
| `ToolCallCapabilities` | 0 | 2 | Client-initiated controls a tool call currently supports. |
| `ToolCallContentChunk` | 2 | 3 | A streamed item of tool-call content. |
| `ToolCallLocation` | 1 | 3 | A file location being accessed or modified by a tool. |
| `ToolCallPermissionSubject` | 1 | 2 | Permission request details for a tool call. |
| `ToolCallUpdate` | 1 | 11 | Represents an upsert for a tool call that the language model has requested. |
| `UnarchiveSessionRequest` | 1 | 2 | **UNSTABLE** |
| `UnarchiveSessionResponse` | 0 | 1 | **UNSTABLE** |
| `UnknownStateUpdate` | 0 | 2 | The Agent cannot currently determine foreground activity. |
| `UnsupportedProtocolVersionErrorData` | 2 | 3 | Data for the `-32022` (Unsupported protocol version) error. |
| `UpdateSessionNotification` | 2 | 3 | Notification containing a session update from the Agent. |
| `Usage` | 1 | 7 | **UNSTABLE** |
| `UsageUpdate` | 0 | 5 | Context window and cost update for a session. |
| `UserMessage` | 1 | 3 | A user message upsert. |

## Type Aliases (29)

| Alias | Underlying Type | Summary |
| :--- | :--- | :--- |
| `AbsolutePath` | `String` | An absolute filesystem path used by the protocol. |
| `AuthMethodId` | `String` | Typed identifier used for auth method values on the wire. |
| `CompactionId` | `String` | Unique identifier for a context compaction within a session. |
| `CursorId` | `String` | **UNSTABLE** |
| `ElicitationId` | `String` | Unique identifier for an elicitation. |
| `ExtNotification` | `Object?` | Allows either side to send an arbitrary notification that is not part of the ACP spec. |
| `ExtRequest` | `Object?` | Allows for sending an arbitrary request that is not part of the ACP spec. |
| `ExtResponse` | `Object?` | Allows for sending an arbitrary response to an extension request that is not part of the ACP spec. |
| `IdempotencyKey` | `String` | A key the Client generates to identify one `session/prompt` submission across attempts. |
| `InitializeProxyRequest` | `InitializeRequest` | **UNSTABLE** |
| `InitializeProxyResponse` | `InitializeResponse` | **UNSTABLE** |
| `McpRequestId` | `String` | **UNSTABLE** |
| `McpServerAcpId` | `String` | **UNSTABLE** |
| `MediaType` | `String` | An Internet media type identifying the format of protocol content. |
| `MessageId` | `String` | Identifier for a message, unique among messages of the same type within a session. |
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
| `SessionId` | `String` | A unique identifier for a conversation session between a Client and Agent. |
| `SessionListCursor` | `String` | An opaque cursor used to paginate `session/list` results. |
| `TerminalId` | `String` | Unique identifier for an Agent-owned terminal within a session. |
| `ToolCallId` | `String` | Unique identifier for a tool call within a session. |

