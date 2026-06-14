import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/ai_repository.dart';

final aiRepositoryProvider = Provider((ref) => AIRepository());

final aiProvider = StateNotifierProvider<AINotifier, AIState>((ref) {
  return AINotifier(ref.watch(aiRepositoryProvider));
});

class AIState {
  final bool isLoading;
  final String? error;
  final String chatResponse;

  AIState({this.isLoading = false, this.error, this.chatResponse = ''});

  AIState copyWith({bool? isLoading, String? error, String? chatResponse}) {
    return AIState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      chatResponse: chatResponse ?? this.chatResponse,
    );
  }
}

class AINotifier extends StateNotifier<AIState> {
  final AIRepository _aiRepository;

  AINotifier(this._aiRepository) : super(AIState());

  Future<void> sendMessage(String message) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _aiRepository.sendMessage(message);
      state = state.copyWith(isLoading: false, chatResponse: response);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<String> analyzeResume(String text) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _aiRepository.analyzeResume(resumeText: text);
      state = state.copyWith(isLoading: false);
      return response;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      rethrow;
    }
  }
}
