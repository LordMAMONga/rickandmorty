import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty/repository.dart';
import 'package:rickandmorty/rick_screen.dart';

import 'cubit/character_cubit.dart';


void main() {
  runApp(
    MaterialApp(
      home: BlocProvider(
        create: (context) => CharacterCubit(CharacterRepository()),
        child: RickScreen(),
      ),
    ),
  );
}