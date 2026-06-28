import '../database.dart';

class UserDetailsTable extends SupabaseTable<UserDetailsRow> {
  @override
  String get tableName => 'User_Details';

  @override
  UserDetailsRow createRow(Map<String, dynamic> data) => UserDetailsRow(data);
}

class UserDetailsRow extends SupabaseDataRow {
  UserDetailsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UserDetailsTable();

  String? get userdetailsId => getField<String>('userdetails_id');
  set userdetailsId(String? value) => setField<String>('userdetails_id', value);

  String get userIdRef => getField<String>('user_idRef')!;
  set userIdRef(String value) => setField<String>('user_idRef', value);

  String? get userType => getField<String>('user_type');
  set userType(String? value) => setField<String>('user_type', value);

  String? get ageLevel => getField<String>('age_level');
  set ageLevel(String? value) => setField<String>('age_level', value);

  String? get council => getField<String>('council');
  set council(String? value) => setField<String>('council', value);

  bool? get isVerified => getField<bool>('is_verified');
  set isVerified(bool? value) => setField<bool>('is_verified', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);

  int? get serviceHoursTotal => getField<int>('serviceHours_total');
  set serviceHoursTotal(int? value) =>
      setField<int>('serviceHours_total', value);

  String? get pronouns => getField<String>('pronouns');
  set pronouns(String? value) => setField<String>('pronouns', value);

  String? get regionCity => getField<String>('region_city');
  set regionCity(String? value) => setField<String>('region_city', value);

  String? get gsVerificationImgLink =>
      getField<String>('gsVerification_imgLink');
  set gsVerificationImgLink(String? value) =>
      setField<String>('gsVerification_imgLink', value);
}
