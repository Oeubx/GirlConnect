import '../database.dart';

class ActivityEntriesTable extends SupabaseTable<ActivityEntriesRow> {
  @override
  String get tableName => 'Activity_Entries';

  @override
  ActivityEntriesRow createRow(Map<String, dynamic> data) =>
      ActivityEntriesRow(data);
}

class ActivityEntriesRow extends SupabaseDataRow {
  ActivityEntriesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ActivityEntriesTable();

  String? get actEId => getField<String>('actE_id');
  set actEId(String? value) => setField<String>('actE_id', value);

  String get userRef => getField<String>('userRef')!;
  set userRef(String value) => setField<String>('userRef', value);

  String? get content => getField<String>('content');
  set content(String? value) => setField<String>('content', value);

  String? get imageUrl => getField<String>('image_url');
  set imageUrl(String? value) => setField<String>('image_url', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get actIdRef => getField<String>('act_idRef');
  set actIdRef(String? value) => setField<String>('act_idRef', value);
}
