class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> rooms;

  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  bool get isPast => dateTime.isBefore(DateTime.now());

  String get formattedDate =>
      '${dateTime.day.toString().padLeft(2, '0')}.'
      '${dateTime.month.toString().padLeft(2, '0')}.'
      '${dateTime.year}';

  String get formattedTime =>
      '${dateTime.hour.toString().padLeft(2, '0')}:'
      '${dateTime.minute.toString().padLeft(2, '0')}';

  String get dayNumber => dateTime.day.toString().padLeft(2, '0');

  String get monthShort => const [
        'ЈАН', 'ФЕВ', 'МАР', 'АПР', 'МАЈ', 'ЈУН',
        'ЈУЛ', 'АВГ', 'СЕП', 'ОКТ', 'НОЕ', 'ДЕК',
      ][dateTime.month - 1];

  String get roomsText => rooms.join(', ');
}
