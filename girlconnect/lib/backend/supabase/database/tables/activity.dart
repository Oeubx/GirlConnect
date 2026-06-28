import '../database.dart';

class ActivityTable extends SupabaseTable<ActivityRow> {
  @override
  String get tableName => 'Activity';

  @override
  ActivityRow createRow(Map<String, dynamic> data) => ActivityRow(data);
}

class ActivityRow extends SupabaseDataRow {
  ActivityRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ActivityTable();

  String? get actId => getField<String>('act_id');
  set actId(String? value) => setField<String>('act_id', value);

  String get actName => getField<String>('act_name')!;
  set actName(String value) => setField<String>('act_name', value);

  String get actCategory => getField<String>('act_category')!;
  set actCategory(String value) => setField<String>('act_category', value);

  String? get actDescription => getField<String>('act_description');
  set actDescription(String? value) =>
      setField<String>('act_description', value);

  bool? get isApproved => getField<bool>('isApproved');
  set isApproved(bool? value) => setField<bool>('isApproved', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get actObjective => getField<String>('act_objective');
  set actObjective(String? value) => setField<String>('act_objective', value);

  String? get actDocumentsRef => getField<String>('act_documentsRef');
  set actDocumentsRef(String? value) =>
      setField<String>('act_documentsRef', value);

  String? get remarks => getField<String>('remarks');
  set remarks(String? value) => setField<String>('remarks', value);

  List<String> get listOfUsersId => getListField<String>('list_ofUsersId');
  set listOfUsersId(List<String>? value) =>
      setListField<String>('list_ofUsersId', value);

  String? get troopLeaderIdRef => getField<String>('troop_leaderIdRef');
  set troopLeaderIdRef(String? value) =>
      setField<String>('troop_leaderIdRef', value);

  List<String> get req2joinListOfUsersId =>
      getListField<String>('req2join_list_ofUsersId');
  set req2joinListOfUsersId(List<String>? value) =>
      setListField<String>('req2join_list_ofUsersId', value);
}
