import 'story.dart';

class StoryBrain {
  int _storyNumber = 0;

  final List<Story> _storyData = [
    Story(
      'Xe của bạn bị xẹp lốp trên một con đường vắng. Bạn quyết định đi nhờ xe. Một chiếc xe tải màu gì sét dừng lại bên cạnh bạn. Một người đàn ông với đôi mắt vô hồn mở cửa xe và hỏi: "Cần đi nhờ không?"',
      'Đồng ý đi nhờ. Cảm ơn vì sự giúp đỡ!',
      'Khoan đã, tôi hơn là tôi nên hỏi anh ta có phải là kẻ giết người không.',
      2,
      1,
    ),
    Story(
      'Người đàn ông nổi giận: "Chỉ có kẻ ngốc mới không tin người lạ!" Anh ta lái xe biến mất trong đêm. Rốt cuộc bạn cũng may mắn tìm được đường về nhà.',
      'Chơi lại',
      'Chơi lại',
      0,
      0,
    ),
    Story(
      'Khi lái xe, người đàn ông thú nhận anh ta từng giết người. Anh ta bước ra khỏi xe ở một ngã rẽ tối, rồi quay lại nhìn bạn.',
      'Giữ bình tĩnh và hỏi anh ta đang định làm gì.',
      'Mở cửa lao ra khỏi xe.',
      4,
      3,
    ),
    Story(
      'Bạn lao ra khỏi xe và may mắn tìm thấy một trạm đèn đường có người. Cuộc hành trình kết thúc an toàn.',
      'Chơi lại',
      'Chơi lại',
      0,
      0,
    ),
    Story(
      'Bạn vẫn bình tĩnh. Người đàn ông dẫn bạn đến một khu phố an toàn và xin lỗi vì đã làm bạn hoảng sợ. Đó là một cuộc phiêu lưu đáng nhớ.',
      'Chơi lại',
      'Chơi lại',
      0,
      0,
    ),
  ];

  String getStory() => _storyData[_storyNumber].storyTitle;
  String getChoice1() => _storyData[_storyNumber].choice1;
  String getChoice2() => _storyData[_storyNumber].choice2;

  void nextStory(int choiceNumber) {
    final Story currentStory = _storyData[_storyNumber];
    final int nextStory = choiceNumber == 1
        ? currentStory.nextStory1
        : currentStory.nextStory2;

    if (nextStory >= 0 && nextStory < _storyData.length) {
      _storyNumber = nextStory;
    }
  }

  bool buttonShouldBeVisible() {
    return _storyNumber < 1 ||
        (_storyNumber == 2);
  }

  bool isEnding() {
    return _storyNumber == 1 ||
        _storyNumber == 3 ||
        _storyNumber == 4;
  }

  void restart() {
    _storyNumber = 0;
  }
}
