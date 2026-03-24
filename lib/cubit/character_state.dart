part of 'character_cubit.dart';

abstract class CharacterState {}

class CharacterInitial extends CharacterState {}

class CharacterLoaded extends CharacterState {
  final List<Character> characters;
  final String? nextPageUrl;
  final bool isFetchingMore;

  CharacterLoaded({
    required this.characters,
    this.nextPageUrl,
    this.isFetchingMore = false,
  });
}

class CharacterError extends CharacterState {
  final String message;
  CharacterError(this.message);
}
