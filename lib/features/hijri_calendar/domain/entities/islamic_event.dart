class IslamicEvent {
  const IslamicEvent({
    required this.title,
    required this.hijriDate,
    this.reminderEnabled = true,
  });

  final String title;
  final String hijriDate;
  final bool reminderEnabled;
}
