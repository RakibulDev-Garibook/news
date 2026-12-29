import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../model/news_model.dart';

enum WebSocketConnectionStatus {
  disconnected,
  connecting,
  connected,
  reconnecting,
}

class NewsSocketService {
  NewsSocketService({required this.webSocketUrl});

  final String webSocketUrl;

  WebSocketChannel? _webSocketChannel;
  StreamSubscription<dynamic>? _messageStreamSubscription;
  Timer? _reconnectDelayTimer;

  int _reconnectAttemptCount = 0;
  bool _isClosedManually = false;

  final StreamController<List<NewsModel>> _newsStreamController =
      StreamController<List<NewsModel>>.broadcast();
  final StreamController<WebSocketConnectionStatus>
      _connectionStatusStreamController =
      StreamController<WebSocketConnectionStatus>.broadcast();

  Stream<List<NewsModel>> get newsStream => _newsStreamController.stream;

  Stream<WebSocketConnectionStatus> get connectionStatusStream =>
      _connectionStatusStreamController.stream;

  Future<void> connect() async {
    _isClosedManually = false;
    _emitConnectionStatus(
      _reconnectAttemptCount == 0
          ? WebSocketConnectionStatus.connecting
          : WebSocketConnectionStatus.reconnecting,
    );

    try {
      Uri parsedWebSocketUri = Uri.parse(webSocketUrl.trim());
      if (parsedWebSocketUri.scheme == 'https') {
        parsedWebSocketUri = parsedWebSocketUri.replace(scheme: 'wss');
      } else if (parsedWebSocketUri.scheme == 'http') {
        parsedWebSocketUri = parsedWebSocketUri.replace(scheme: 'ws');
      }
      final WebSocketChannel channel =
          WebSocketChannel.connect(parsedWebSocketUri);
      _webSocketChannel = channel;

      await channel.ready;

      if (_isClosedManually || _webSocketChannel != channel) {
        await channel.sink.close();
        return;
      }

      _messageStreamSubscription = channel.stream.listen(
        _handleIncomingMessage,
        onError: (Object error) {
          debugPrint('WebSocket stream error: $error');
          _scheduleReconnect();
        },
        onDone: () {
          debugPrint('WebSocket closed (code: ${channel.closeCode}, reason: ${channel.closeReason})');
          _scheduleReconnect();
        },
        cancelOnError: true,
      );

      _reconnectAttemptCount = 0;
      _emitConnectionStatus(WebSocketConnectionStatus.connected);
      debugPrint('WebSocket connected to $webSocketUrl');
    } catch (error) {
      debugPrint('WebSocket connect failed ($webSocketUrl): $error');
      _scheduleReconnect();
    }
  }

  void _handleIncomingMessage(dynamic rawMessage) {
    if (rawMessage is! String) return;

    try {
      final Object? decodedJson = jsonDecode(rawMessage);
      if (decodedJson is! Map<String, dynamic>) return;

      final Object? articleData = decodedJson['data'];
      if (articleData is Map<String, dynamic>) {
        final NewsModel parsedArticle = NewsModel.fromJson(articleData);
        debugPrint('WebSocket parsed 1 article: ${parsedArticle.title}');
        if (!_newsStreamController.isClosed) {
          _newsStreamController.add(<NewsModel>[parsedArticle]);
        }
      } else if (articleData is List<dynamic>) {
        final List<NewsModel> parsedArticles = <NewsModel>[];
        for (final Object? entry in articleData) {
          if (entry is Map<String, dynamic>) {
            parsedArticles.add(NewsModel.fromJson(entry));
          }
        }
        debugPrint('WebSocket parsed batch of ${parsedArticles.length} articles');
        if (parsedArticles.isNotEmpty && !_newsStreamController.isClosed) {
          _newsStreamController.add(parsedArticles);
        }
      }
    } catch (error, stackTrace) {
      debugPrint('WebSocket parse error: $error');
      debugPrint('$stackTrace');
    }
  }

  void _scheduleReconnect() {
    _closeActiveChannel();

    if (_isClosedManually) return;

    _emitConnectionStatus(WebSocketConnectionStatus.reconnecting);

    final int delayInSeconds = (1 << _reconnectAttemptCount).clamp(1, 30);
    _reconnectAttemptCount++;

    _reconnectDelayTimer?.cancel();
    _reconnectDelayTimer = Timer(
      Duration(seconds: delayInSeconds),
      connect,
    );
  }

  void _closeActiveChannel() {
    _messageStreamSubscription?.cancel();
    _messageStreamSubscription = null;

    _webSocketChannel?.sink.close();
    _webSocketChannel = null;
  }

  void _emitConnectionStatus(WebSocketConnectionStatus nextStatus) {
    if (!_connectionStatusStreamController.isClosed) {
      _connectionStatusStreamController.add(nextStatus);
    }
  }

  void disconnect() {
    _isClosedManually = true;
    _reconnectDelayTimer?.cancel();
    _reconnectDelayTimer = null;

    _closeActiveChannel();
    _emitConnectionStatus(WebSocketConnectionStatus.disconnected);
  }

  void dispose() {
    disconnect();
    _newsStreamController.close();
    _connectionStatusStreamController.close();
  }
}
