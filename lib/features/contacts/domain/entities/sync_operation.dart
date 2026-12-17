enum SyncOperation { create, update, delete }

class PendingSyncOperation {
  const PendingSyncOperation({
    required this.id,
    required this.contactId,
    required this.operation,
    required this.payload,
    required this.attempts,
    required this.revision,
    this.remoteId,
  });

  final int id;
  final String contactId;
  final SyncOperation operation;
  final Map<String, Object?> payload;
  final int attempts;
  final int revision;
  final int? remoteId;
}

class SyncReport {
  const SyncReport({this.succeeded = 0, this.failed = 0});

  final int succeeded;
  final int failed;
}
