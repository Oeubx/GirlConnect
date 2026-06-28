import '../database.dart';

class ActivitySubDetailsTable extends SupabaseTable<ActivitySubDetailsRow> {
  @override
  String get tableName => 'Activity SubDetails';

  @override
  ActivitySubDetailsRow createRow(Map<String, dynamic> data) =>
      ActivitySubDetailsRow(data);
}

class ActivitySubDetailsRow extends SupabaseDataRow {
  ActivitySubDetailsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => ActivitySubDetailsTable();

  String? get subActId => getField<String>('sub_act_id');
  set subActId(String? value) => setField<String>('sub_act_id', value);

  String get actIdRef => getField<String>('act_idRef')!;
  set actIdRef(String value) => setField<String>('act_idRef', value);

  int? get numOfParticipants => getField<int>('num_ofParticipants');
  set numOfParticipants(int? value) =>
      setField<int>('num_ofParticipants', value);

  String? get troopNum => getField<String>('troop_num');
  set troopNum(String? value) => setField<String>('troop_num', value);

  String? get approxCost => getField<String>('approx_cost');
  set approxCost(String? value) => setField<String>('approx_cost', value);

  String? get srcOfFunds => getField<String>('src_ofFunds');
  set srcOfFunds(String? value) => setField<String>('src_ofFunds', value);

  String? get programType => getField<String>('program_type');
  set programType(String? value) => setField<String>('program_type', value);

  String? get medalSchemeStatus => getField<String>('medalScheme_status');
  set medalSchemeStatus(String? value) =>
      setField<String>('medalScheme_status', value);

  List<String> get sdgAlignment => getListField<String>('sdg_alignment')!;
  set sdgAlignment(List<String> value) =>
      setListField<String>('sdg_alignment', value);

  DateTime? get startingDate => getField<DateTime>('starting_date');
  set startingDate(DateTime? value) =>
      setField<DateTime>('starting_date', value);

  DateTime? get endingDate => getField<DateTime>('ending_date');
  set endingDate(DateTime? value) => setField<DateTime>('ending_date', value);

  String? get location => getField<String>('location');
  set location(String? value) => setField<String>('location', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);

  String? get role => getField<String>('role');
  set role(String? value) => setField<String>('role', value);
}
