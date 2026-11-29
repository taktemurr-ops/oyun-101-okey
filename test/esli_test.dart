import 'package:flutter_test/flutter_test.dart';
import 'package:kart_motoru/kart_motoru.dart';
import 'package:oyun_101_okey/oyun_101_okey.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('Eşli 101: 33 dilde ad, anlatım ve eşli kurallar', () {
    expect(esli101Config.title.length, 33);
    expect(esli101Config.tagline.length, 33);
    for (final s in esli101Config.tutorial) {
      expect(s.text.length, 33);
    }
    expect(esli101Rules.gameId, esli101Id);
    expect(esli101Rules.levelCount, 100000);
    final r = esli101Rules.rulesFor(1) as Okey101Rules;
    expect(r.partnerships, isTrue);
  });

  test('Eşli 101: bölümler oyun sonuna kadar oynanır, eşlerin puanı aynı', () {
    final planner = LevelPlanner(gameId: esli101Id, optionalMechanics: const []);
    for (final lv in [1, 2, 3, 5, 10, 500, 50000]) {
      final gl = esli101Rules.build(planner.spec(lv));
      expect(gl.validation.ok, isTrue, reason: 'bölüm $lv');
      final end = TableGameRules.simulate(gl.puzzle, quick: true);
      expect(end.over, isTrue, reason: 'bölüm $lv');
      expect(end.scores[0], end.scores[2]);
      expect(end.scores[1], end.scores[3]);
    }
  }, timeout: const Timeout(Duration(minutes: 8)));
}
