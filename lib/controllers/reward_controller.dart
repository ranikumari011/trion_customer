import 'dart:async';
import 'package:get/get.dart';

class RewardController extends GetxController {
  final List<Map<String, dynamic>> rewardCards = [
    {"time": "00:59:22", "image": "assets/image/tv.png"},
    {"time": "01:15:30", "image": "assets/image/shpphire.png"},
    {"time": "02:45:10", "image": "assets/image/sapp.png"},
  ];

  var countdowns = <Duration>[].obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();


    countdowns.assignAll(
      rewardCards.map((e) {
        final parts = e['time'].split(":").map(int.parse).toList();
        return Duration(
          hours: parts[0],
          minutes: parts[1],
          seconds: parts[2],
        );
      }),
    );


    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final List<Duration> updated = [];
      for (final duration in countdowns) {
        if (duration.inSeconds > 0) {
          updated.add(duration - const Duration(seconds: 1));
        } else {
          updated.add(Duration.zero);
        }
      }
      countdowns.assignAll(updated);
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }


  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours.remainder(100));
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds";
  }
}
