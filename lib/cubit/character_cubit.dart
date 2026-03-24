import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../character_model.dart';
import '../repository.dart';

part 'character_state.dart';

class CharacterCubit extends Cubit<CharacterState> {
  final CharacterRepository repository;

  CharacterCubit(this.repository) : super(CharacterInitial());

  Future<void> loadCharacters() async {
    try {
      if (state is CharacterInitial) {
        final response = await repository.fetchCharacters();
        emit(
          CharacterLoaded(
            characters: response.characters,
            nextPageUrl: response.nextPageUrl,
          ),
        );
      } else if (state is CharacterLoaded) {
        final currentState = state as CharacterLoaded;

        if (currentState.nextPageUrl == null || currentState.isFetchingMore)
          return;

        emit(
          CharacterLoaded(
            characters: currentState.characters,
            nextPageUrl: currentState.nextPageUrl,
            isFetchingMore: true,
          ),
        );

        final response = await repository.fetchCharacters(
          currentState.nextPageUrl,
        );

        final updatedCharacters = List<Character>.from(currentState.characters)
          ..addAll(response.characters);

        emit(
          CharacterLoaded(
            characters: updatedCharacters,
            nextPageUrl: response.nextPageUrl,
            isFetchingMore: false,
          ),
        );
      }
    } catch (e) {
      emit(CharacterError(e.toString()));
    }
  }
}
