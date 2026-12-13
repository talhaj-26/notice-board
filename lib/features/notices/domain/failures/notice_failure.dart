/// Domain-level failures. The presentation layer turns these into friendly,
/// localised messages; raw exceptions never reach the UI.
sealed class NoticeFailure implements Exception {
  const NoticeFailure();
}

class FetchFailure extends NoticeFailure {
  const FetchFailure();
}

class SaveFailure extends NoticeFailure {
  const SaveFailure({required this.operation});

  final SaveOperation operation;
}

enum SaveOperation { markOne, markAll, markUnread }
