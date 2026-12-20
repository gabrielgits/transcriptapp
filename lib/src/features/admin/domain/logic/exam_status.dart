/// Exam lifecycle: `pending` (published, listed to students, cannot be started)
/// -> `ongoing` (open, students can start) -> `finished` (closed; unsubmitted
/// tests become `missing`).
abstract final class ExamStatus {
  static const pending = 'pending';
  static const ongoing = 'ongoing';
  static const finished = 'finished';

  static const values = [pending, ongoing, finished];

  /// The only status a staff member can move [from] to, or `null` at the end.
  static String? next(String from) => switch (from) {
        pending => ongoing,
        ongoing => finished,
        _ => null,
      };

  static bool canTransition(String from, String to) => next(from) == to;
}
