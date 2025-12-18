class AlarmSetup {
  AlarmSetup({
    required this.id,
    required this.dateTime,
    required this.lable,
    required this.assetAudioPath,
    required this.loopAudio,
    required this.vibrate,
    required this.rintTonePath,
    required this.isActive,
  });

  final int id;
  final DateTime dateTime;
  final String lable;
  final String assetAudioPath;
  final bool loopAudio;
  final bool vibrate;
  final String? rintTonePath;
  final bool isActive;

  
}
