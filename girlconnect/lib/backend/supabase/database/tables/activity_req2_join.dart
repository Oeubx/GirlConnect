import '../database.dart';

class ActivityReq2JoinTable extends SupabaseTable<ActivityReq2JoinRow> {
  @override
  String get tableName => 'Activity_Req2Join';

  @override
  ActivityReq2JoinRow createRow(Map<String, dynamic> data) =>
      ActivityReq2JoinRow(data);
}

class ActivityReq2JoinRow extends SupabaseDataRow {
  ActivityReq2JoinRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ActivityReq2JoinTable();

  String? get req2joinId => getField<String>('req2join_id');
  set req2joinId(String? value) => setField<String>('req2join_id', value);

  String? get activityIdRef => getField<String>('activity_idRef');
  set activityIdRef(String? value) => setField<String>('activity_idRef', value);

  String? get userIdRef => getField<String>('user_idRef');
  set userIdRef(String? value) => setField<String>('user_idRef', value);

  String? get documentLink => getField<String>('document_link');
  set documentLink(String? value) => setField<String>('document_link', value);

  String? get remarks => getField<String>('remarks');
  set remarks(String? value) => setField<String>('remarks', value);

  bool? get isApproved => getField<bool>('isApproved');
  set isApproved(bool? value) => setField<bool>('isApproved', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);
}
