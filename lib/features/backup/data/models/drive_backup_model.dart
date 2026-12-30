class DriveBackupModel {
  final String id;
  final String? name;
  final String? size;
  final DateTime? modifiedTime;
  const DriveBackupModel({
    required this.id,
    this.name,
    this.size,
    this.modifiedTime,
  });
}
