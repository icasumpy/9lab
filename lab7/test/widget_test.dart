import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab7/main.dart';
import 'package:lab7/story_brain.dart';

void main() {
  test('story branches lead to the expected stories', () {
    final StoryBrain storyBrain = StoryBrain();

    storyBrain.nextStory(1);
    expect(storyBrain.getChoice1(), 'Giữ bình tĩnh và hỏi anh ta đang định làm gì.');

    storyBrain.nextStory(2);
    expect(storyBrain.isEnding(), isTrue);

    storyBrain.restart();
    expect(storyBrain.getChoice1(), 'Đồng ý đi nhờ. Cảm ơn vì sự giúp đỡ!');
  });

  testWidgets('shows story choices and restart at an ending', (tester) async {
    await tester.pumpWidget(const DestiniApp());

    expect(find.text('Đồng ý đi nhờ. Cảm ơn vì sự giúp đỡ!'), findsOneWidget);
    expect(find.byType(TextButton), findsNWidgets(2));

    final StoryBrain storyBrain = StoryBrain();
    storyBrain.nextStory(2);
    expect(storyBrain.isEnding(), isTrue);
  });
}
