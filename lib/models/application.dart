enum ApplicationStatus {
  wishlist('Wishlist'),
  preparing('Preparing'),
  applied('Applied'),
  accepted('Accepted'),
  rejected('Rejected');

  const ApplicationStatus(this.label);

  final String label;
}

class DocumentItem {
  const DocumentItem(this.name, {this.done = false});

  final String name;
  final bool done;

  DocumentItem toggled() => DocumentItem(name, done: !done);
}

const defaultDocuments = [
  DocumentItem("Bachelor's diploma"),
  DocumentItem('Transcript of records'),
  DocumentItem('CV / Resume'),
  DocumentItem('Motivation letter'),
  DocumentItem('English certificate'),
  DocumentItem('Recommendation letter'),
  DocumentItem('Passport'),
  DocumentItem('Application fee'),
];

class Application {
  const Application({
    this.id,
    required this.university,
    required this.programme,
    this.city = '',
    this.country = '',
    this.status = ApplicationStatus.wishlist,
    this.tuition,
    this.duration = '',
    this.deadline,
    this.scholarshipPercent = 0,
    this.website = '',
    this.documents = defaultDocuments,
  });

  /// Null until the application has been saved.
  final int? id;
  final String university;
  final String programme;
  final String city;
  final String country;
  final ApplicationStatus status;

  /// Yearly tuition in euros.
  final int? tuition;
  final String duration;
  final DateTime? deadline;
  final int scholarshipPercent;
  final String website;
  final List<DocumentItem> documents;

  int? get finalTuition {
    final value = tuition;
    if (value == null) return null;
    return (value * (100 - scholarshipPercent) / 100).round();
  }

  /// Still to be sent, so the deadline matters.
  bool get isUnsent =>
      status == ApplicationStatus.wishlist ||
      status == ApplicationStatus.preparing;

  int get documentsReady => documents.where((d) => d.done).length;

  double get documentProgress =>
      documents.isEmpty ? 0 : documentsReady / documents.length;

  Application copyWith({
    int? id,
    ApplicationStatus? status,
    List<DocumentItem>? documents,
  }) {
    return Application(
      id: id ?? this.id,
      university: university,
      programme: programme,
      city: city,
      country: country,
      status: status ?? this.status,
      tuition: tuition,
      duration: duration,
      deadline: deadline,
      scholarshipPercent: scholarshipPercent,
      website: website,
      documents: documents ?? this.documents,
    );
  }
}

/// Whole calendar days from [today] to [date]; negative if [date] has passed.
int daysUntil(DateTime date, DateTime today) {
  final from = DateTime.utc(today.year, today.month, today.day);
  final to = DateTime.utc(date.year, date.month, date.day);
  return to.difference(from).inDays;
}

String formatDate(DateTime date) {
  String two(int value) => value.toString().padLeft(2, '0');
  return '${two(date.day)}.${two(date.month)}.${date.year}';
}
