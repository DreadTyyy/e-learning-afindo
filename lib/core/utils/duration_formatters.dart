String durationFormatters(Duration duration) {
  final totalSeconds = duration.inSeconds;
  if (totalSeconds <= 0) {
    return '0 dtk';
  }

  final hours = duration.inHours;
  final minutes = duration.inMinutes.remainder(60);
  final seconds = duration.inSeconds.remainder(60);

  if (hours > 0) {
    return minutes > 0 ? '$hours jam $minutes mnt' : '$hours jam'; 
  }

  if (minutes > 0) {
    return seconds > 0 ? '$minutes mnt $seconds dtk' : '$minutes mnt';
  }

  return '$seconds dtk';
}