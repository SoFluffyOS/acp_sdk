/// Shared, zero-dependency runtime for `acp_sdk`.
///
/// Includes:
/// - Fault-tolerant JSON parsing helpers ([AcpJson])
/// - Structured exception types ([AcpException], [AcpFormatException],
///   [AcpRpcException], [AcpTransportException], [AcpTimeoutException],
///   [AcpCancelledException])
/// - JSON-RPC 2.0 wire types ([JsonRpcMessage], [JsonRpcId], [JsonRpcError])
/// - Transports ([AcpTransport], [NdjsonTransport], [MemoryTransport])
/// - Bidirectional connection ([AcpConnection], [AcpCancelToken],
///   [AcpRequestContext])
library;

export 'src/runtime/connection.dart';
export 'src/runtime/exceptions.dart';
export 'src/runtime/json_rpc.dart';
export 'src/runtime/json_utils.dart';
export 'src/runtime/transport.dart';
