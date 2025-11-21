import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:convert';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../models/pipeline_status.dart';
import 'report_screen.dart';

class StatusScreen extends StatefulWidget {
  final String prompt;

  const StatusScreen({super.key, required this.prompt});

  @override
  State<StatusScreen> createState() => _StatusScreenState();
}

class _StatusScreenState extends State<StatusScreen> {
  WebSocketChannel? _channel;
  final List<PipelineStage> _stages = [];
  final List<String> _logs = [];
  final ScrollController _scrollController = ScrollController();
  Map<String, dynamic>? _metrics;

  @override
  void initState() {
    super.initState();
    _connectWebSocket();
  }

  void _connectWebSocket() {
    try {
      // For Android emulator, use 10.0.2.2 instead of localhost
      // For iOS simulator, localhost works fine
      // For physical device, use your computer's IP address
      _channel = WebSocketChannel.connect(
        Uri.parse('ws://localhost:8000/ws/status'),
      );

      // Send the prompt
      _channel!.sink.add(jsonEncode({'prompt': widget.prompt}));

      // Listen to messages
      _channel!.stream.listen(
        (message) {
          if (!mounted) return;
          final data = jsonDecode(message);
          setState(() {
            if (data['type'] == 'STATUS') {
              _updateStage(data);
            } else if (data['type'] == 'LOG') {
              _logs.add(data['message']);
              _scrollToBottom();
            } else if (data['type'] == 'COMPLETE') {
              _metrics = data['metrics'];
              _navigateToReport();
            }
          });
        },
        onError: (error) {
          if (mounted) {
            _showError('Connection error. Ensure backend is running on port 8000.');
          }
        },
        onDone: () {
          debugPrint('WebSocket closed');
        },
      );
    } catch (e) {
      if (mounted) {
        _showError('Failed to connect to backend. Check your network connection.');
      }
    }
  }

  void _updateStage(Map<String, dynamic> data) {
    final existingIndex = _stages.indexWhere((s) => s.name == data['stage']);
    if (existingIndex != -1) {
      _stages[existingIndex] = PipelineStage(
        name: data['stage'],
        status: data['status'],
        message: data['message'],
        timestamp: data['timestamp'],
      );
    } else {
      _stages.add(PipelineStage(
        name: data['stage'],
        status: data['status'],
        message: data['message'],
        timestamp: data['timestamp'],
      ));
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.red.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        action: SnackBarAction(
          label: 'RETRY',
          textColor: Colors.white,
          onPressed: () {
            _connectWebSocket();
          },
        ),
      ),
    );
  }

  void _navigateToReport() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _metrics != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ReportScreen(metrics: _metrics!),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0A0E27),
              Color(0xFF1E293B),
              Color(0xFF0F172A),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ShaderMask(
                                shaderCallback: (bounds) => const LinearGradient(
                                  colors: [Color(0xFF00D9FF), Color(0xFF3B82F6)],
                                ).createShader(bounds),
                                child: const Text(
                                  '🛡️ ThreatForge - Live Pipeline',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Autonomous agents are building your defense...',
                                style: TextStyle(color: Colors.white60, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      // Timeline
                      Expanded(
                        child: _buildTimeline(),
                      ),
                      const SizedBox(height: 16),
                      
                      // Logs
                      Expanded(
                        child: _buildLogs(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeline() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF00D9FF).withOpacity(0.3),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.timeline, color: Color(0xFF00D9FF), size: 24),
              SizedBox(width: 8),
              Text(
                'Pipeline Timeline',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00D9FF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: _stages.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(color: Color(0xFF00D9FF)),
                        SizedBox(height: 16),
                        Text(
                          'Initializing agents...',
                          style: TextStyle(color: Colors.white60),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: _stages.length,
                    itemBuilder: (context, index) {
                      final stage = _stages[index];
                      return _buildStageItem(stage);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStageItem(PipelineStage stage) {
    final isComplete = stage.status == 'complete';
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 500),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isComplete
                          ? const Color(0xFF10B981).withOpacity(0.2)
                          : const Color(0xFF00D9FF).withOpacity(0.2),
                      border: Border.all(
                        color: isComplete ? const Color(0xFF10B981) : const Color(0xFF00D9FF),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (isComplete ? const Color(0xFF10B981) : const Color(0xFF00D9FF))
                              .withOpacity(0.3),
                          blurRadius: 8,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Center(
                      child: isComplete
                          ? TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: const Duration(milliseconds: 300),
                              builder: (context, value, child) {
                                return Transform.scale(
                                  scale: value,
                                  child: const Icon(Icons.check, color: Color(0xFF10B981), size: 20),
                                );
                              },
                            )
                          : const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFF00D9FF),
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          stage.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          stage.message,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white60,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.access_time, size: 12, color: Colors.white38),
                            const SizedBox(width: 4),
                            Text(
                              stage.timestamp,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.white38,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLogs() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A).withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF00D9FF).withOpacity(0.3),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.terminal, color: Color(0xFF00D9FF), size: 24),
              SizedBox(width: 8),
              Text(
                'Live Agent Logs',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00D9FF),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(12),
              child: _logs.isEmpty
                  ? const Center(
                      child: Text(
                        'Waiting for agent output...',
                        style: TextStyle(color: Colors.white38),
                      ),
                    )
                  : ListView.builder(
                      controller: _scrollController,
                      itemCount: _logs.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 4.0),
                          child: Text(
                            _logs[index],
                            style: const TextStyle(
                              fontFamily: 'Courier',
                              fontSize: 12,
                              color: Color(0xFF10B981),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _channel?.sink.close();
    _scrollController.dispose();
    super.dispose();
  }
}
