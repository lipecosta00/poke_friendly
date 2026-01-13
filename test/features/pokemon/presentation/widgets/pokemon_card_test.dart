import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poke_friendly/core/utils/extensions.dart';
import 'package:poke_friendly/features/pokemon/presentation/widgets/pokemon_card.dart';

import '../../../../fixtures/pokemon_fixture.dart';

void main() {
  group('PokemonCard', () {
    final testPokemon = PokemonFixture.pikachu;

    testWidgets('should display Pokemon name', (tester) async {
      // arrange
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PokemonCard(
              pokemon: testPokemon,
              onTap: () {},
            ),
          ),
        ),
      );

      // assert
      expect(find.text(testPokemon.name.capitalize()), findsOneWidget);
    });

    testWidgets('should display Pokemon ID formatted', (tester) async {
      // arrange
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PokemonCard(
              pokemon: testPokemon,
              onTap: () {},
            ),
          ),
        ),
      );

      // assert
      expect(find.text(testPokemon.id.toPokemonId()), findsOneWidget);
    });

    testWidgets('should display Pokemon types', (tester) async {
      // arrange
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PokemonCard(
              pokemon: testPokemon,
              onTap: () {},
            ),
          ),
        ),
      );

      // assert
      for (final type in testPokemon.types) {
        expect(find.text(type.name.capitalize()), findsOneWidget);
      }
    });

    testWidgets('should display Pokemon image', (tester) async {
      // arrange
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PokemonCard(
              pokemon: testPokemon,
              onTap: () {},
            ),
          ),
        ),
      );

      // assert
      expect(find.byType(CachedNetworkImage), findsOneWidget);
    });

    testWidgets('should call onTap when card is tapped', (tester) async {
      // arrange
      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PokemonCard(
              pokemon: testPokemon,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      // act
      await tester.tap(find.byType(InkWell));
      await tester.pumpAndSettle();

      // assert
      expect(tapped, true);
    });

    testWidgets('should be wrapped in Card widget', (tester) async {
      // arrange
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PokemonCard(
              pokemon: testPokemon,
              onTap: () {},
            ),
          ),
        ),
      );

      // assert
      expect(find.byType(Card), findsOneWidget);
    });

    testWidgets('should display Hero widget for image transition',
        (tester) async {
      // arrange
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PokemonCard(
              pokemon: testPokemon,
              onTap: () {},
            ),
          ),
        ),
      );

      // assert
      expect(find.byType(Hero), findsOneWidget);
      final hero = tester.widget<Hero>(find.byType(Hero));
      expect(hero.tag, equals('pokemon-${testPokemon.id}'));
    });
  });
}
