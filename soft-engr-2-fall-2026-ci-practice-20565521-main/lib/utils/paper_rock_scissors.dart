import 'dart:math';

class PaperRockScissors {
  static const List<String> choices = ['Paper', 'Rock', 'Scissors'];

  String randomChoice([Random? random]) =>
      choices[(random ?? Random()).nextInt(choices.length)];

  /// Returns 'Win', 'Lose', or 'Tie' from the player's point of view.
  String play(String player, String computer) {
    if (player == computer) return 'Tie';
    const beats = {
      'Paper': 'Rock',
      'Rock': 'Scissors',
      'Scissors': 'Paper',
    };
    return beats[player] == computer ? 'Win' : 'Lose';
  }
}
